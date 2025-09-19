From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eduke32: 0-unstable-2025-08-13 -> 0-unstable-2025-09-13
Date: Fri, 19 Sep 2025 07:32:23 +0000
Message-ID: <444247.patch.18391e403588@nixpkgs.nixlore.dev>
In-Reply-To: <444247@nixpkgs.nixlore.dev>
References: <444247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444247/commits/18391e403588ef31b32786557e72c8f68116e14d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/eduke32/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ed/eduke32/package.nix b/pkgs/by-name/ed/eduke32/package.nix
index b9d06b2bc209..84fa68acfff0 100644
--- a/pkgs/by-name/ed/eduke32/package.nix
+++ b/pkgs/by-name/ed/eduke32/package.nix
@@ -27,14 +27,14 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "eduke32";
-  version = "0-unstable-2025-08-13";
+  version = "0-unstable-2025-09-13";
 
   src = fetchFromGitLab {
     domain = "voidpoint.io";
     owner = "terminx";
     repo = "eduke32";
-    rev = "126f35ca8c24368f101996523935d08b269f45be";
-    hash = "sha256-TuCb2LLeg/MZ3fG1fqGNNeJb8qLjom0nXger8cMgk1c=";
+    rev = "e5aad188685d005f8ad65478384693fc0dc0c83f";
+    hash = "sha256-0iICExzsw/l/QjGJDJ6X+08+dzwsA+6tjaOWKNrXsjs=";
     deepClone = true;
     leaveDotGit = true;
     postFetch = ''
