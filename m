From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] stalwart-vandelay: 1.0.15 -> 2.0.1
Date: Fri, 04 Dec 2026 03:19:01 +0000
Message-ID: <597317.patch.d5ab59fb7a3a@nixpkgs.nixlore.dev>
In-Reply-To: <597317@nixpkgs.nixlore.dev>
References: <597317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597317/commits/d5ab59fb7a3afa070c48d40c8b4506d04d2e8dbe
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* diff: https://github.com/stalwartlabs/vandelay/compare/v1.0.15...v2.0.1
* changelog: https://github.com/stalwartlabs/vandelay/releases/tag/v2.0.1

Supersedes: #597001
---
 pkgs/by-name/st/stalwart-vandelay/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stalwart-vandelay/package.nix b/pkgs/by-name/st/stalwart-vandelay/package.nix
index 2e9bf65b58fb..e94e1dd69a4b 100644
--- a/pkgs/by-name/st/stalwart-vandelay/package.nix
+++ b/pkgs/by-name/st/stalwart-vandelay/package.nix
@@ -12,15 +12,15 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "vandelay";
-  version = "1.0.15";
+  version = "2.0.1";
 
   src = fetchFromGitHub {
     owner = "stalwartlabs";
     repo = "vandelay";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dOKnbdMwfJvVCGZWICfaVmMU+VHxVOodm7YDoSN6Kk0=";
+    hash = "sha256-zDfcmT5e3voJ99TEf0CLJnVIyNqjX02kHmPO753Ehbc=";
   };
-  cargoHash = "sha256-AAbNeKB0Msyud1H/3s6vgPmkDoIM2+t0exvLNYx/AM8=";
+  cargoHash = "sha256-ZPSb0h+cA/7DG6DvzujqxuaBETN1ATmWtUzyzUVG2tU=";
 
   __structuredAttrs = true;
   __darwinAllowLocalNetworking = true;
