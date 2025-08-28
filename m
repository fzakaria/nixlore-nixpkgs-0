From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pick-colour-picker: unstable-2022-05-08 -> 1.5.0
Date: Thu, 28 Aug 2025 02:33:17 +0000
Message-ID: <437754.patch.35d6b3661397@nixpkgs.nixlore.dev>
In-Reply-To: <437754@nixpkgs.nixlore.dev>
References: <437754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437754/commits/35d6b36613972e94818282f90e187579d2c72305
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
