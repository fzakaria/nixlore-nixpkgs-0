From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] atlas: 1.3.0 -> 1.4.0
Date: Wed, 25 Nov 2026 05:42:34 +0000
Message-ID: <592835.patch.22d1a53f9aa0@nixpkgs.nixlore.dev>
In-Reply-To: <592835@nixpkgs.nixlore.dev>
References: <592835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592835/commits/22d1a53f9aa0e4561baa28770a809cf911d86976
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/atlas/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/at/atlas/package.nix b/pkgs/by-name/at/atlas/package.nix
index 3180ae8a7c9f..b75ed299de13 100644
--- a/pkgs/by-name/at/atlas/package.nix
+++ b/pkgs/by-name/at/atlas/package.nix
@@ -9,19 +9,19 @@
 
 buildGoModule (finalAttrs: {
   pname = "atlas";
-  version = "1.3.0";
+  version = "1.4.0";
 
   src = fetchFromGitHub {
     owner = "ariga";
     repo = "atlas";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4zn/+xdcWzgB5SVZQ6tHBowrf33pvcKr1775MVcDQSc=";
+    hash = "sha256-E0AAZlAi9tXbGi9RrwH0kkJZcXaBhLy4t4gc1xsiHYw=";
   };
 
   modRoot = "cmd/atlas";
 
   proxyVendor = true;
-  vendorHash = "sha256-9yg8VkRtyaMQjCAAOHIG4A9QSV1VOFOLBK9cTrE83a4=";
+  vendorHash = "sha256-XTBUv3wsaJe3A45ssx75iZL+QFIJB+oAv2Ct4GWrWSc=";
 
   nativeBuildInputs = [ installShellFiles ];
 
