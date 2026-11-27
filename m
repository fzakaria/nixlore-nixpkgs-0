From: "unless" <unlessgames@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elm-language-server: 2.8.0 -> 2.10.0
Date: Fri, 27 Nov 2026 02:39:40 +0000
Message-ID: <593945.patch.b634db3c0810@nixpkgs.nixlore.dev>
In-Reply-To: <593945@nixpkgs.nixlore.dev>
References: <593945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593945/commits/b634db3c08103ddb81d9b3f213e2378143dc385d
X-GitHub-Login: unlessgames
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
 
