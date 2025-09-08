From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pick-colour-picker: unstable-2022-05-08 -> 1.5.0
Date: Mon, 08 Sep 2025 09:42:26 +0000
Message-ID: <441160.patch.3fb656c1fd9c@nixpkgs.nixlore.dev>
In-Reply-To: <441160@nixpkgs.nixlore.dev>
References: <441160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441160/commits/3fb656c1fd9cc0cec7e3f22493fade427f4157d4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pick-colour-picker/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pi/pick-colour-picker/package.nix b/pkgs/by-name/pi/pick-colour-picker/package.nix
index f5a7964fcd58..a60aaa552059 100644
--- a/pkgs/by-name/pi/pick-colour-picker/package.nix
+++ b/pkgs/by-name/pi/pick-colour-picker/package.nix
@@ -10,7 +10,7 @@
 
 python3Packages.buildPythonPackage {
   pname = "pick-colour-picker";
-  version = "unstable-2022-05-08";
+  version = "1.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
