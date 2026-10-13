From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] omp: 18.10.0 -> 18.10.3
Date: Tue, 13 Oct 2026 04:03:11 +0000
Message-ID: <573481.patch.d0374ad603d1@nixpkgs.nixlore.dev>
In-Reply-To: <573481@nixpkgs.nixlore.dev>
References: <573481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573481/commits/d0374ad603d10fa8b3bfd5ce8ee8b41548c2fb0e
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/can1357/oh-my-pi/releases/tag/v18.10.3
Assisted-By: OpenAI Codex GPT-6 Luna in omp
---
 pkgs/by-name/om/omp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/om/omp/package.nix b/pkgs/by-name/om/omp/package.nix
index 25c16401d1ab..66c726335793 100644
--- a/pkgs/by-name/om/omp/package.nix
+++ b/pkgs/by-name/om/omp/package.nix
@@ -32,7 +32,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "omp";
-  version = "18.10.0";
+  version = "18.10.3";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -41,12 +41,12 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "can1357";
     repo = "oh-my-pi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2ql/3YrFfEycm7JrC7fshlauNYfuFo/W7gBEEMMc0XA=";
+    hash = "sha256-pEL3aKxRQAeuEfy2/liM3aTBlSMzBT1V3pBb7OYbdGA=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) src;
-    hash = "sha256-/FKY3vS6DP9baO/46asGKt7sSFPVV5HuDOpTWTI3meQ=";
+    hash = "sha256-WEt4sJ1PLQ7DtXW1nZOhTAXpkGloc4kbNqBJNotqJAw=";
   };
 
   postPatch = ''
