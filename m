From: "Anders Kaseorg" <andersk@mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] openafs: Reattach comments to corresponding flags
Date: Sun, 06 Dec 2026 22:05:33 +0000
Message-ID: <598487.patch.9c4a6a979f0e@nixpkgs.nixlore.dev>
In-Reply-To: <598487@nixpkgs.nixlore.dev>
References: <598487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598487/commits/9c4a6a979f0e1260339fcfeeb9eac3061d32d216
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These comments were accidentally detached by the treewide reformatting
commit 1a3b084c63132d11eece4ea7d109723429ff2a71.

Signed-off-by: Anders Kaseorg <andersk@mit.edu>
(cherry picked from commit 8adedae5d46c0e6e90b10e82d8d025d56a6f9039)
---
 pkgs/by-name/op/openafs/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/op/openafs/package.nix b/pkgs/by-name/op/openafs/package.nix
index ffab1e28cbf1..ce828f782f1e 100644
--- a/pkgs/by-name/op/openafs/package.nix
+++ b/pkgs/by-name/op/openafs/package.nix
@@ -16,13 +16,13 @@
   docbook_xml_dtd_43,
   libtool_2,
   nixosTests,
-  withDevdoc ? false,
+  withDevdoc ? false, # Extra developer documentation
   doxygen,
-  dblatex, # Extra developer documentation
-  withNcurses ? false,
-  ncurses, # Extra ncurses utilities. Needed for debugging and monitoring.
-  withTsm ? false,
-  tsm-client, # Tivoli Storage Manager Backup Client from IBM
+  dblatex,
+  withNcurses ? false, # Extra ncurses utilities. Needed for debugging and monitoring.
+  ncurses,
+  withTsm ? false, # Tivoli Storage Manager Backup Client from IBM
+  tsm-client,
 }:
 
 let
