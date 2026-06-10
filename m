From: =?utf-8?q?Tom=C3=A1s_Rivera?= <tomas.riveral@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wikicurses: use tag and hash
Date: Wed, 10 Jun 2026 14:40:49 +0000
Message-ID: <530390.patch.16acddf7e9a0@nixpkgs.nixlore.dev>
In-Reply-To: <530390@nixpkgs.nixlore.dev>
References: <530390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530390/commits/16acddf7e9a061be778b20a1b8c26ac544f21b89
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wikicurses/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wi/wikicurses/package.nix b/pkgs/by-name/wi/wikicurses/package.nix
index 48ac7762a14f..e0524aa061b8 100644
--- a/pkgs/by-name/wi/wikicurses/package.nix
+++ b/pkgs/by-name/wi/wikicurses/package.nix
@@ -15,8 +15,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
   src = fetchFromGitHub {
     owner = "ids1024";
     repo = "wikicurses";
-    rev = "v${finalAttrs.version}";
-    sha256 = "0f14s4qx3q5pr5vn460c34b5mbz2xs62d8ljs3kic8gmdn8x2knm";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-1U7RkW31IRbn0JKiJozu4q9aFhkMGGJ3ybfg0THRJDg=";
   };
 
   outputs = [
