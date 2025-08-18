From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eduke32: 0-unstable-2025-07-04 -> 0-unstable-2025-08-13
Date: Mon, 18 Aug 2025 09:11:57 +0000
Message-ID: <434680.patch.0c3aa1f691a6@nixpkgs.nixlore.dev>
In-Reply-To: <434680@nixpkgs.nixlore.dev>
References: <434680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434680/commits/0c3aa1f691a6cbc6b76a6036dfea72d87ea7e619
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/eduke32/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ed/eduke32/package.nix b/pkgs/by-name/ed/eduke32/package.nix
index 6f8644c2d827..b9d06b2bc209 100644
--- a/pkgs/by-name/ed/eduke32/package.nix
+++ b/pkgs/by-name/ed/eduke32/package.nix
@@ -27,14 +27,14 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "eduke32";
-  version = "0-unstable-2025-07-04";
+  version = "0-unstable-2025-08-13";
 
   src = fetchFromGitLab {
     domain = "voidpoint.io";
     owner = "terminx";
     repo = "eduke32";
-    rev = "388752735c68456b89d8acffcb836e6802308007";
-    hash = "sha256-QQ0qKY/ZK0SwxMkZ76792w7iCO+ZpGWGJutHJW1e5+Q=";
+    rev = "126f35ca8c24368f101996523935d08b269f45be";
+    hash = "sha256-TuCb2LLeg/MZ3fG1fqGNNeJb8qLjom0nXger8cMgk1c=";
     deepClone = true;
     leaveDotGit = true;
     postFetch = ''
