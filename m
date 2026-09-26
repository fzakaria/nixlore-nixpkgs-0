From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elmPackages.elm-language-server: 2.8.0 -> 2.10.0
Date: Sat, 26 Sep 2026 01:43:59 +0000
Message-ID: <567030.patch.7c907f887beb@nixpkgs.nixlore.dev>
In-Reply-To: <567030@nixpkgs.nixlore.dev>
References: <567030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567030/commits/7c907f887bebd4250726c5a7ecd06843af5dfef3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/elm/packages/elm-language-server/default.nix  | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/elm/packages/elm-language-server/default.nix b/pkgs/development/compilers/elm/packages/elm-language-server/default.nix
index 933cb9e60069..0cfd7de8f7a8 100644
--- a/pkgs/development/compilers/elm/packages/elm-language-server/default.nix
+++ b/pkgs/development/compilers/elm/packages/elm-language-server/default.nix
@@ -7,16 +7,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "elm-language-server";
-  version = "2.8.0";
+  version = "2.10.0";
 
   src = fetchFromGitHub {
     owner = "elm-tooling";
     repo = "elm-language-server";
     tag = finalAttrs.version;
-    hash = "sha256-OU6VoMu5Qnawxt02vT0B/37VipiBzlLBlZbQbnu8PEE=";
+    hash = "sha256-S+g5I7HlVvs1Z5xR9uJdZcTCreufEq/nujtJXY6y53o=";
   };
 
-  npmDepsHash = "sha256-jb59LiP2EZpTkc4o/t+9j287W01tDgbwFpAsWZCCL/k=";
+  npmDepsHash = "sha256-jItCa+WRWpI3qWPvz/XcqpIHAGmtp+BLAFUJ0YQk194=";
 
   npmBuildScript = "compile";
 
