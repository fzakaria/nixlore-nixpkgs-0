From: "Paul Joubert" <paul@trespaul.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpstan: 2.3.1 -> 2.3.2
Date: Sat, 24 Oct 2026 21:58:44 +0000
Message-ID: <578529.patch.69fc2617b053@nixpkgs.nixlore.dev>
In-Reply-To: <578529@nixpkgs.nixlore.dev>
References: <578529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578529/commits/69fc2617b05347113aed9e15bdb77b9ce94facca
X-GitHub-Login: trespaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/phpstan/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ph/phpstan/package.nix b/pkgs/by-name/ph/phpstan/package.nix
index 221497187d45..cd38f7a95134 100644
--- a/pkgs/by-name/ph/phpstan/package.nix
+++ b/pkgs/by-name/ph/phpstan/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "phpstan";
-  version = "2.3.1";
+  version = "2.3.2";
 
   src = fetchFromGitHub {
     owner = "phpstan";
     repo = "phpstan";
     tag = finalAttrs.version;
-    hash = "sha256-4AcBzS9o2912EpJZcLwnEepipERrlGeltVU8pww7ssg=";
+    hash = "sha256-ZSUfAAGzaLAzdXbWwid+ck8BPIiiPQNl+l0KGaUREII=";
   };
 
   nativeBuildInputs = [
