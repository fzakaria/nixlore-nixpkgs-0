From: "bepz" <bepz@bepz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.ghrepo-stats: remove outdated patch of beautifulsoup4 requires
Date: Sat, 18 Jul 2026 11:25:16 +0000
Message-ID: <543202.patch.ce97a57bbbe8@nixpkgs.nixlore.dev>
In-Reply-To: <543202@nixpkgs.nixlore.dev>
References: <543202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543202/commits/ce97a57bbbe8f6d269f62b2cd5e1c4534fb10951
X-GitHub-Login: bepz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ghrepo-stats/default.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/development/python-modules/ghrepo-stats/default.nix b/pkgs/development/python-modules/ghrepo-stats/default.nix
index 4b66dddd0d61..29ed998584e0 100644
--- a/pkgs/development/python-modules/ghrepo-stats/default.nix
+++ b/pkgs/development/python-modules/ghrepo-stats/default.nix
@@ -20,12 +20,6 @@ buildPythonPackage rec {
     hash = "sha256-zdBIX/uetkOAalg4uJPWXRL9WUgNN+hmqUwQDTdzrzA=";
   };
 
-  postPatch = ''
-    # https://github.com/mrbean-bremen/ghrepo-stats/pull/1
-    substituteInPlace setup.py \
-      --replace "bs4" "beautifulsoup4"
-  '';
-
   propagatedBuildInputs = [
     beautifulsoup4
     matplotlib
