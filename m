From: "Lucas Ransan" <lucas@ransan.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ocamlPackages.frama-c-luncov: 0.2.4-unstable-2025-11-24 -> 0.2.6
Date: Tue, 28 Jul 2026 16:35:55 +0000
Message-ID: <546747.patch.d489a86df833@nixpkgs.nixlore.dev>
In-Reply-To: <546747@nixpkgs.nixlore.dev>
References: <546747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546747/commits/d489a86df8332dc751fa216f774025e2fe920e8f
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/frama-c-luncov/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/ocaml-modules/frama-c-luncov/default.nix b/pkgs/development/ocaml-modules/frama-c-luncov/default.nix
index ba4591729be4..32a4f0c7cf74 100644
--- a/pkgs/development/ocaml-modules/frama-c-luncov/default.nix
+++ b/pkgs/development/ocaml-modules/frama-c-luncov/default.nix
@@ -11,15 +11,15 @@
 
 buildDunePackage (finalAttrs: {
   pname = "frama-c-luncov";
-  version = "0.2.4-unstable-2025-11-24";
+  version = "0.2.6";
 
   src = fetchFromGitLab {
+    domain = "git.frama-c.com";
     group = "pub";
     owner = "ltest";
     repo = "luncov";
-    domain = "git.frama-c.com";
-    rev = "76b14a41ae9e5eacb90649cb1401a75e37a61d52"; # latest commit from stable/germanium branch
-    hash = "sha256-dp693isevR4N4V/3FZ1lnbw0xjR+CuAK8BD/Bwvny0E";
+    rev = finalAttrs.version;
+    hash = "sha256-rj/JGGr368UlEdtb1yXn9PpkU6fQCdxB8wQ2gIlYmrY=";
   };
 
   nativeBuildInputs = [
