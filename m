From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.discordpy: 2.6.4 -> 2.7.1
Date: Sun, 13 Sep 2026 20:51:15 +0000
Message-ID: <563007.patch.687f408c6c4b@nixpkgs.nixlore.dev>
In-Reply-To: <563007@nixpkgs.nixlore.dev>
References: <563007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563007/commits/687f408c6c4b5083e63a5b4483b85a01cf0a0919
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/discordpy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/discordpy/default.nix b/pkgs/development/python-modules/discordpy/default.nix
index 5ec1779e8e7e..fe4078f6b043 100644
--- a/pkgs/development/python-modules/discordpy/default.nix
+++ b/pkgs/development/python-modules/discordpy/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "discord.py";
-  version = "2.6.4";
+  version = "2.7.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Rapptz";
     repo = "discord.py";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-glFXgTNdOQ3cG/jlvi/1ASon2HpcoKli45IhLhjpIvA=";
+    hash = "sha256-WH1HgzJ2pVyxX0/6j8XsBQcEeR88bBrNrOtQOC8ZCWE=";
   };
 
   build-system = [ setuptools ];
