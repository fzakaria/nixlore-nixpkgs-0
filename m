From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] posting: 2.10.0 -> 2.11.0
Date: Sat, 03 Oct 2026 03:42:53 +0000
Message-ID: <569659.patch.204c1167adac@nixpkgs.nixlore.dev>
In-Reply-To: <569659@nixpkgs.nixlore.dev>
References: <569659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569659/commits/204c1167adac9d2209242efd2c7c9581ff9af11f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/posting/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/posting/package.nix b/pkgs/by-name/po/posting/package.nix
index 134d7a58e33e..d186119d84e3 100644
--- a/pkgs/by-name/po/posting/package.nix
+++ b/pkgs/by-name/po/posting/package.nix
@@ -6,14 +6,14 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "posting";
-  version = "2.10.0";
+  version = "2.11.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "darrenburns";
     repo = "posting";
     tag = finalAttrs.version;
-    hash = "sha256-4L/MfXd6JYk2Viam9/gegpCkwrNWbK7A05Jnu/SedYs=";
+    hash = "sha256-2mLcHBynA5QmA70XSiuoJz7xpzMFAIY1frqNclU7HHs=";
   };
 
   pythonRelaxDeps = true;
