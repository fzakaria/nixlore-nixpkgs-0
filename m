From: "RustyNova" <50844553+RustyNova016@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] multi-scrobbler: 0.16.5 -> 0.20.0, new maintainer
Date: Fri, 16 Oct 2026 08:11:06 +0000
Message-ID: <574753.patch.4555943ecbdb@nixpkgs.nixlore.dev>
In-Reply-To: <574753@nixpkgs.nixlore.dev>
References: <574753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574753/commits/4555943ecbdb79aecdbf82d0212673dd66b06543
X-GitHub-Login: RustyNova016
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/multi-scrobbler/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/mu/multi-scrobbler/package.nix b/pkgs/by-name/mu/multi-scrobbler/package.nix
index 576c43fe806f..d71dc4da62f6 100644
--- a/pkgs/by-name/mu/multi-scrobbler/package.nix
+++ b/pkgs/by-name/mu/multi-scrobbler/package.nix
@@ -9,18 +9,18 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "multi-scrobbler";
-  version = "0.19.2";
+  version = "0.20.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "FoxxMD";
     repo = "multi-scrobbler";
     tag = finalAttrs.version;
-    hash = "sha256-werlhhYukOhzPc5WfMeDf5fE7dPtgyxw1BIKesYUr2Q=";
+    hash = "sha256-D5qU4cF647bB4kmjqnNSOoVoGaALtA/52cnjqDendfE=";
   };
 
   npmDepsFetcherVersion = 2;
-  npmDepsHash = "sha256-QkIvTLBKScxFYdvDsh6vZBPj0GH3LN4luWAqpKjKIxw=";
+  npmDepsHash = "sha256-EJfFbkxTqtvJX4GD0wbuALwxgY9UpE9oBV647dvNvN4=";
 
   nativeBuildInputs = [ makeWrapper ];
 
@@ -70,7 +70,7 @@ buildNpmPackage (finalAttrs: {
     homepage = "https://github.com/FoxxMD/multi-scrobbler";
     changelog = "https://github.com/FoxxMD/multi-scrobbler/releases/tag/${finalAttrs.version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ philocalyst ];
+    maintainers = with lib.maintainers; [ philocalyst RustyNova ];
     mainProgram = "multi-scrobbler";
     platforms = lib.platforms.unix;
   };
