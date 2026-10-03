From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] free5gc-chf: 1.2.5 -> 1.2.6
Date: Sat, 03 Oct 2026 09:53:18 +0000
Message-ID: <569729.patch.0c67cb794d24@nixpkgs.nixlore.dev>
In-Reply-To: <569729@nixpkgs.nixlore.dev>
References: <569729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569729/commits/0c67cb794d242ca34480c41094c7e1891eef0391
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/free5gc-chf/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fr/free5gc-chf/package.nix b/pkgs/by-name/fr/free5gc-chf/package.nix
index e6e9aea1c44b..fc12ad350649 100644
--- a/pkgs/by-name/fr/free5gc-chf/package.nix
+++ b/pkgs/by-name/fr/free5gc-chf/package.nix
@@ -7,17 +7,17 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "free5gc-chf";
-  version = "1.2.5";
+  version = "1.2.6";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "free5gc";
     repo = "chf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-a1EsTS8PKJjJWVha50paHgKOEapumYV2SjXPUVw2aDM=";
+    hash = "sha256-YfHOC2yoTiIVtamYNj0qGLel8qyVg5Qyg34bH9JViRA=";
   };
 
-  vendorHash = "sha256-irPwy7v1OfceRx7i7XMyaHANUZLMMisLqdxxGnPWEe4=";
+  vendorHash = "sha256-gBihJVQDSqvgjuS4I7Madu2w0RsoLKOMRTMebRkPH54=";
 
   ldflags = [
     "-X github.com/free5gc/util/version.VERSION=v${finalAttrs.version}"
