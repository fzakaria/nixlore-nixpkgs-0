From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] free5gc-chf: 1.2.3 -> 1.2.5
Date: Thu, 13 Aug 2026 21:28:18 +0000
Message-ID: <552428.patch.41ff4db52d53@nixpkgs.nixlore.dev>
In-Reply-To: <552428@nixpkgs.nixlore.dev>
References: <552428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552428/commits/41ff4db52d5377d63e678cdcb5eea6b64d7fa981
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/free5gc-chf/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fr/free5gc-chf/package.nix b/pkgs/by-name/fr/free5gc-chf/package.nix
index 6230e7f1010a..e6e9aea1c44b 100644
--- a/pkgs/by-name/fr/free5gc-chf/package.nix
+++ b/pkgs/by-name/fr/free5gc-chf/package.nix
@@ -7,17 +7,17 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "free5gc-chf";
-  version = "1.2.3";
+  version = "1.2.5";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "free5gc";
     repo = "chf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rKAig3y7rGDoUpMoB5k58eIf+w7S3PhTsxObzLmUrmM=";
+    hash = "sha256-a1EsTS8PKJjJWVha50paHgKOEapumYV2SjXPUVw2aDM=";
   };
 
-  vendorHash = "sha256-/7GH6f4+Ao183AWxJIv6cndhoVE6Dnishgl8ER0knsQ=";
+  vendorHash = "sha256-irPwy7v1OfceRx7i7XMyaHANUZLMMisLqdxxGnPWEe4=";
 
   ldflags = [
     "-X github.com/free5gc/util/version.VERSION=v${finalAttrs.version}"
