From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] mint-x-icons: 1.7.8 -> 1.7.9
Date: Wed, 07 Oct 2026 10:13:22 +0000
Message-ID: <571259.patch.e7a684707985@nixpkgs.nixlore.dev>
In-Reply-To: <571259@nixpkgs.nixlore.dev>
References: <571259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571259/commits/e7a684707985ec57142b5f248d601a37eb11cf11
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/linuxmint/mint-x-icons/compare/1.7.8...1.7.9
---
 pkgs/by-name/mi/mint-x-icons/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/mint-x-icons/package.nix b/pkgs/by-name/mi/mint-x-icons/package.nix
index c34ee1ace6b2..59b4bf0cc2dd 100644
--- a/pkgs/by-name/mi/mint-x-icons/package.nix
+++ b/pkgs/by-name/mi/mint-x-icons/package.nix
@@ -10,13 +10,13 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "mint-x-icons";
-  version = "1.7.8";
+  version = "1.7.9";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "mint-x-icons";
     rev = version;
-    hash = "sha256-bdSco76DYcHraHb12vleNCPs86rTHPCtl+caMhtkJUM=";
+    hash = "sha256-q1IcoVA7G8U5TG1TicNHlMfnhwkE9qk1mhVmzpFZZvs=";
   };
 
   propagatedBuildInputs = [
