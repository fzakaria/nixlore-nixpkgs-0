From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] highscore-mednafen: 0-unstable-2026-01-05 -> 0-unstable-2026-01-28
Date: Fri, 30 Jan 2026 09:15:41 +0000
Message-ID: <485261.patch.231e3939e0b7@nixpkgs.nixlore.dev>
In-Reply-To: <485261@nixpkgs.nixlore.dev>
References: <485261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485261/commits/231e3939e0b708132600e2775f43942559ab9c89
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/highscore-mednafen/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hi/highscore-mednafen/package.nix b/pkgs/by-name/hi/highscore-mednafen/package.nix
index 8f5ba7d3ec83..af5b3a86db61 100644
--- a/pkgs/by-name/hi/highscore-mednafen/package.nix
+++ b/pkgs/by-name/hi/highscore-mednafen/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "highscore-mednafen";
-  version = "0-unstable-2026-01-05";
+  version = "0-unstable-2026-01-28";
 
   src = fetchFromGitHub {
     owner = "highscore-emu";
     repo = "mednafen-highscore";
-    rev = "fc1d23378594c5ed6aa1d89d555b4276214e1e11";
-    hash = "sha256-YHVV6/8JTESLtGA5jFozE5IhXHB4RaUaT2yvFd7wGo8=";
+    rev = "2e8e49ee3155b2497b6a79f815f097e46e23ac0e";
+    hash = "sha256-XGJpKQIBJ0Xu7w9FPc8xw8EKRLb5Y+0bhy8z8OuPOIg=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/highscore";
