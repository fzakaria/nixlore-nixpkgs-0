From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] umbriel: 0-unstable-2026-09-25 -> 0-unstable-2026-10-04
Date: Mon, 05 Oct 2026 12:37:21 +0000
Message-ID: <570499.patch.08116fb13c22@nixpkgs.nixlore.dev>
In-Reply-To: <570499@nixpkgs.nixlore.dev>
References: <570499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570499/commits/08116fb13c228d874cef7e393c5521048e86913b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/um/umbriel/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/um/umbriel/package.nix b/pkgs/by-name/um/umbriel/package.nix
index 8070fade2d7b..03858e768ac1 100644
--- a/pkgs/by-name/um/umbriel/package.nix
+++ b/pkgs/by-name/um/umbriel/package.nix
@@ -30,7 +30,7 @@
 }:
 stdenv.mkDerivation {
   pname = "umbriel";
-  version = "0-unstable-2026-09-25";
+  version = "0-unstable-2026-10-04";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -39,8 +39,8 @@ stdenv.mkDerivation {
     owner = "noctalia-dev";
     repo = "umbriel";
     # No tagged releases yet
-    rev = "834607334f9bb13a22b1e2a53bf47cfbfa5be7dd";
-    hash = "sha256-2xnCu7VEW4OywjVW9dwYLQg0Gl4aDNKKrJnX8eGH/rY=";
+    rev = "6adcbc043c7462871874e87d12587082f77d78f3";
+    hash = "sha256-vhaVNM/GM1fZcY3lsggNcr+NrwUmoCd/zBJz09vwjc8=";
   };
 
   nativeBuildInputs = [
