From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lyra: 1.6.1 -> 1.7.0
Date: Thu, 07 Aug 2025 22:13:42 +0000
Message-ID: <431858.patch.497f8c256484@nixpkgs.nixlore.dev>
In-Reply-To: <431858@nixpkgs.nixlore.dev>
References: <431858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431858/commits/497f8c2564845f0637ad481188ea0a5ffc2fddfc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ly/lyra/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ly/lyra/package.nix b/pkgs/by-name/ly/lyra/package.nix
index a52e8896e9e4..edb94873f5dc 100644
--- a/pkgs/by-name/ly/lyra/package.nix
+++ b/pkgs/by-name/ly/lyra/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation rec {
   pname = "lyra";
-  version = "1.6.1";
+  version = "1.7.0";
 
   src = fetchFromGitHub {
     owner = "bfgroup";
     repo = "lyra";
     rev = version;
-    sha256 = "sha256-tS2SPLiKaL8C35AmOXyJPstFUfynkE/A53rurqiySbI=";
+    sha256 = "sha256-X8wJwSfOo7v2SKYrKJ4RhpEmOdEkS8lPHIqCxP46VF4=";
   };
 
   nativeBuildInputs = [
