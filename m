From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/pgbackrest: drop wolfgangwalther as maintainer
Date: Thu, 27 Aug 2026 08:06:59 +0000
Message-ID: <556954.patch.3f2d8cf3a90d@nixpkgs.nixlore.dev>
In-Reply-To: <556954@nixpkgs.nixlore.dev>
References: <556954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556954/commits/3f2d8cf3a90de4129f50a9977b25e05065670ef2
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not using this anymore and don't want to stand in anyone's way.
---
 nixos/modules/services/backup/pgbackrest.nix | 4 ----
 nixos/tests/pgbackrest/posix.nix             | 4 ----
 nixos/tests/pgbackrest/sftp.nix              | 4 ----
 3 files changed, 12 deletions(-)

diff --git a/nixos/modules/services/backup/pgbackrest.nix b/nixos/modules/services/backup/pgbackrest.nix
index bb5c45604926..7d39abc1975b 100644
--- a/nixos/modules/services/backup/pgbackrest.nix
+++ b/nixos/modules/services/backup/pgbackrest.nix
@@ -90,10 +90,6 @@ let
 in
 
 {
-  meta = {
-    maintainers = with lib.maintainers; [ wolfgangwalther ];
-  };
-
   # TODO: Add enableServer option and corresponding pgBackRest TLS server service.
   # TODO: Write wrapper around pgbackrest to turn --repo=<name> into --repo=<number>
   # The following two are dependent on improvements upstream:
diff --git a/nixos/tests/pgbackrest/posix.nix b/nixos/tests/pgbackrest/posix.nix
index aede13ff5cf8..fd75cf45d03a 100644
--- a/nixos/tests/pgbackrest/posix.nix
+++ b/nixos/tests/pgbackrest/posix.nix
@@ -6,10 +6,6 @@ in
 {
   name = "pgbackrest-posix";
 
-  meta = {
-    maintainers = with lib.maintainers; [ wolfgangwalther ];
-  };
-
   nodes.primary =
     {
       pkgs,
diff --git a/nixos/tests/pgbackrest/sftp.nix b/nixos/tests/pgbackrest/sftp.nix
index efc2b2b7aa69..3ec641cb61b9 100644
--- a/nixos/tests/pgbackrest/sftp.nix
+++ b/nixos/tests/pgbackrest/sftp.nix
@@ -6,10 +6,6 @@ in
 {
   name = "pgbackrest-sftp";
 
-  meta = {
-    maintainers = with lib.maintainers; [ wolfgangwalther ];
-  };
-
   nodes.primary =
     {
       pkgs,
