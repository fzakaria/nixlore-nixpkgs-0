From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresql*: switch back to upstream tags
Date: Wed, 11 Nov 2026 08:45:14 +0000
Message-ID: <586621.patch.ec212d5f703f@nixpkgs.nixlore.dev>
In-Reply-To: <586621@nixpkgs.nixlore.dev>
References: <586621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586621/commits/ec212d5f703f91079b2ada011986fa7f90357e2b
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/14.nix | 2 +-
 pkgs/servers/sql/postgresql/15.nix | 2 +-
 pkgs/servers/sql/postgresql/16.nix | 2 +-
 pkgs/servers/sql/postgresql/17.nix | 2 +-
 pkgs/servers/sql/postgresql/18.nix | 2 +-
 5 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/14.nix b/pkgs/servers/sql/postgresql/14.nix
index 2513806f47b4..57106af9ee08 100644
--- a/pkgs/servers/sql/postgresql/14.nix
+++ b/pkgs/servers/sql/postgresql/14.nix
@@ -1,6 +1,6 @@
 import ./generic.nix {
   version = "14.25";
-  rev = "9adcf5f8847e0f485a390b1d3ea40688068d71bd";
+  rev = "refs/tags/REL_14_25";
   hash = "sha256-sPOtXwzoU1Gr5YBXwEy3Zi45Aoziv4ZGi4wCXAKUX2o=";
   muslPatches = {
     disable-test-collate-icu-utf8 = {
diff --git a/pkgs/servers/sql/postgresql/15.nix b/pkgs/servers/sql/postgresql/15.nix
index bba6684d3368..3ed1a14ef20f 100644
--- a/pkgs/servers/sql/postgresql/15.nix
+++ b/pkgs/servers/sql/postgresql/15.nix
@@ -1,6 +1,6 @@
 import ./generic.nix {
   version = "15.20";
-  rev = "6a84c5137e820f46f0123276f546eec5b9a56e70";
+  rev = "refs/tags/REL_15_20";
   hash = "sha256-1Ovoo3TVGWYGc97gatchDXZLjtJ8vx096d8sev7fgFo=";
   muslPatches = {
     dont-use-locale-a = {
diff --git a/pkgs/servers/sql/postgresql/16.nix b/pkgs/servers/sql/postgresql/16.nix
index 39ba994ece76..3df6d0953d47 100644
--- a/pkgs/servers/sql/postgresql/16.nix
+++ b/pkgs/servers/sql/postgresql/16.nix
@@ -1,6 +1,6 @@
 import ./generic.nix {
   version = "16.16";
-  rev = "c0534eb02de050ac1035ad7b3ad7c3f02980f153";
+  rev = "refs/tags/REL_16_16";
   hash = "sha256-9vGNkKrv1eiAy/q50pgvQxQQfsI0yCujI5wrwuE+bIk=";
   muslPatches = {
     dont-use-locale-a = {
diff --git a/pkgs/servers/sql/postgresql/17.nix b/pkgs/servers/sql/postgresql/17.nix
index 3f628cc24f7c..3a87f026a64f 100644
--- a/pkgs/servers/sql/postgresql/17.nix
+++ b/pkgs/servers/sql/postgresql/17.nix
@@ -1,6 +1,6 @@
 import ./generic.nix {
   version = "17.12";
-  rev = "702b3dc86d35bcc08c8e23cffa3c4d9fe9d32c85";
+  rev = "refs/tags/REL_17_12";
   hash = "sha256-+DD+nYTFHwyDW3CIMoeTnCfyxQBXl9gvHlUmo4eOFjo=";
   muslPatches = {
     dont-use-locale-a = {
diff --git a/pkgs/servers/sql/postgresql/18.nix b/pkgs/servers/sql/postgresql/18.nix
index b66bee39ab41..1eba7a10c95d 100644
--- a/pkgs/servers/sql/postgresql/18.nix
+++ b/pkgs/servers/sql/postgresql/18.nix
@@ -1,6 +1,6 @@
 import ./generic.nix {
   version = "18.7";
-  rev = "f5c41f6681c910b3f69951bf6fb97c6d74605d25";
+  rev = "refs/tags/REL_18_7";
   hash = "sha256-w4i0GEdrJBn56ZSgn/BsCe3QPAj0wZjl8odggO2cTXI=";
   muslPatches = {
     dont-use-locale-a = {
