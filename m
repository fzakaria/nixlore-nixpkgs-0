From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mytetra: 1.44.183 -> 1.44.232
Date: Thu, 09 Jul 2026 04:33:24 +0000
Message-ID: <539820.patch.4b4be60deba9@nixpkgs.nixlore.dev>
In-Reply-To: <539820@nixpkgs.nixlore.dev>
References: <539820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539820/commits/4b4be60deba928841da50c5649a06320437317b4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/my/mytetra/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/my/mytetra/package.nix b/pkgs/by-name/my/mytetra/package.nix
index 373864b8f1b1..47a2e7012cfb 100644
--- a/pkgs/by-name/my/mytetra/package.nix
+++ b/pkgs/by-name/my/mytetra/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation rec {
   pname = "mytetra";
-  version = "1.44.183";
+  version = "1.44.232";
 
   src = fetchFromGitHub {
     owner = "xintrea";
     repo = "mytetra_dev";
     rev = "v.${version}";
-    sha256 = "sha256-9fPioIws+9rzczCsbtOS/ra4eW5FZZeiKmDpqJqx3MQ=";
+    sha256 = "sha256-eku8bwFcQd0Hjffzg/GyiMzJ4S19PtviR0RIjQ+Ysdc=";
   };
 
   nativeBuildInputs = [
