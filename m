From: "Shahar \"Dawn\" Or" <mightyiampresence@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] dijo: update github username NerdyPepper -> oppiliappan
Date: Sun, 31 Aug 2025 14:29:07 +0000
Message-ID: <438928.patch.5da0d471e652@nixpkgs.nixlore.dev>
In-Reply-To: <438928@nixpkgs.nixlore.dev>
References: <438928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438928/commits/5da0d471e652e57daf62b405af5b1af1724ec6b1
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/dijo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/di/dijo/package.nix b/pkgs/by-name/di/dijo/package.nix
index 2134c1067262..aeae2d2bd52c 100644
--- a/pkgs/by-name/di/dijo/package.nix
+++ b/pkgs/by-name/di/dijo/package.nix
@@ -10,7 +10,7 @@ rustPlatform.buildRustPackage rec {
   version = "0.2.7";
   buildInputs = [ ncurses ];
   src = fetchFromGitHub {
-    owner = "NerdyPepper";
+    owner = "oppiliappan";
     repo = "dijo";
     rev = "v${version}";
     sha256 = "sha256-g+A8BJxqoAvm9LTLrLnClVGtFJCQ2gT0mDGAov/6vXE=";
@@ -20,7 +20,7 @@ rustPlatform.buildRustPackage rec {
 
   meta = with lib; {
     description = "Scriptable, curses-based, digital habit tracker";
-    homepage = "https://github.com/NerdyPepper/dijo";
+    homepage = "https://github.com/oppiliappan/dijo";
     license = licenses.mit;
     maintainers = [ ];
     mainProgram = "dijo";
