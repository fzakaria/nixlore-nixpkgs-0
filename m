From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] garm-provider-incus: 0.1.5 -> 0.1.6
Date: Wed, 02 Dec 2026 19:08:56 +0000
Message-ID: <596766.patch.87e475ec1544@nixpkgs.nixlore.dev>
In-Reply-To: <596766@nixpkgs.nixlore.dev>
References: <596766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596766/commits/87e475ec154466d8d342c07a0989faeda857e941
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/garm-provider-incus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ga/garm-provider-incus/package.nix b/pkgs/by-name/ga/garm-provider-incus/package.nix
index 95d888939938..f741a8ce6432 100644
--- a/pkgs/by-name/ga/garm-provider-incus/package.nix
+++ b/pkgs/by-name/ga/garm-provider-incus/package.nix
@@ -8,14 +8,14 @@
 
 buildGoModule (finalAttrs: {
   pname = "garm-provider-incus";
-  version = "0.1.5";
+  version = "0.1.6";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "cloudbase";
     repo = "garm-provider-incus";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0xBNhuULfUYzy6mou80gr/kW6mooIe8h1OCkVO3RdmI=";
+    hash = "sha256-FvQ39Anb8196xrvYQUAY1qgWVOrdgFL3roSb41ZM3XA=";
   };
 
   vendorHash = null;
