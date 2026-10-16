From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] umbriel: 0-unstable-2026-10-06 -> 0-unstable-2026-10-16
Date: Fri, 16 Oct 2026 15:23:31 +0000
Message-ID: <574873.patch.eabba8a09092@nixpkgs.nixlore.dev>
In-Reply-To: <574873@nixpkgs.nixlore.dev>
References: <574873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574873/commits/eabba8a090920729f5e7b8ed40f95ac16b99f1e3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/um/umbriel/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/um/umbriel/package.nix b/pkgs/by-name/um/umbriel/package.nix
index 4bbf18047842..36477a66f8ec 100644
--- a/pkgs/by-name/um/umbriel/package.nix
+++ b/pkgs/by-name/um/umbriel/package.nix
@@ -31,7 +31,7 @@
 }:
 stdenv.mkDerivation {
   pname = "umbriel";
-  version = "0-unstable-2026-10-06";
+  version = "0-unstable-2026-10-16";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -40,8 +40,8 @@ stdenv.mkDerivation {
     owner = "noctalia-dev";
     repo = "umbriel";
     # No tagged releases yet
-    rev = "9091e3feb75473f38a6cc300ea99f03ad0b2b6e8";
-    hash = "sha256-YwWujqwEAN2uw+zYeu6G8DQlEq4WjZhTAFFAjRQuALk=";
+    rev = "5cea311e7e7d6eba3ea41f5c4ca826971340f7cc";
+    hash = "sha256-gzJplsRdXQLosa6joO3jFHN18GivNcYHc1zsw/z2bCo=";
   };
 
   nativeBuildInputs = [
