From: "Raphael Borun Das Gupta" <git@raphael.dasgupta.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/scripts/get-maintainer-pings-between: drop documentation
Date: Fri, 07 Nov 2025 14:36:38 +0000
Message-ID: <459475.patch.2f46dc62dd3c@nixpkgs.nixlore.dev>
In-Reply-To: <459475@nixpkgs.nixlore.dev>
References: <459475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459475/commits/2f46dc62dd3c7d525a42d8fabd957c2196243a43
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The script was dropped
in commit 44e4c1ba9f7521ab1ffcd04691677c3a306897ef
as part of PR #452566,
but the corresponding README entry was left in place.

This change removes that README entry.
---
 maintainers/scripts/README.md | 11 -----------
 1 file changed, 11 deletions(-)

diff --git a/maintainers/scripts/README.md b/maintainers/scripts/README.md
index 6ae6cb851bc4..fd6e8bd21f64 100644
--- a/maintainers/scripts/README.md
+++ b/maintainers/scripts/README.md
@@ -52,17 +52,6 @@ The maintainer is designated by a `selector` which must be one of:
 
 [`maintainer-list.nix`]: ../maintainer-list.nix
 
-### `get-maintainer-pings-between.sh`
-
-Gets which maintainers would be pinged between two Nixpkgs revisions.
-Outputs a JSON object on stdout mapping GitHub usernames to the attributes that they would be getting pinged for.
-
-Example:
-
-```sh
-maintainers/scripts/get-maintainer-pings-between.sh HEAD^ HEAD
-```
-
 ## Conventions
 
 ### `sha-to-sri.py`
