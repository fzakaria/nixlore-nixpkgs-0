From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresql*: switch back to upstream tags
Date: Wed, 11 Nov 2026 08:17:42 +0000
Message-ID: <586603.patch.212094ae434b@nixpkgs.nixlore.dev>
In-Reply-To: <586603@nixpkgs.nixlore.dev>
References: <586603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586603/commits/212094ae434b1411b64241b100fa7fdbea9ae966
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
 pkgs/servers/sql/postgresql/19.nix | 2 +-
 6 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/14.nix b/pkgs/servers/sql/postgresql/14.nix
index c5aecf935f6e..24e008a90f5a 100644
--- a/pkgs/servers/sql/postgresql/14.nix
+++ b/pkgs/servers/sql/postgresql/14.nix
@@ -1,6 +1,6 @@
 {
   version = "14.25";
-  rev = "9adcf5f8847e0f485a390b1d3ea40688068d71bd";
+  rev = "refs/tags/REL_14_25";
   hash = "sha256-sPOtXwzoU1Gr5YBXwEy3Zi45Aoziv4ZGi4wCXAKUX2o=";
   muslPatches = {
     disable-test-collate-icu-utf8 = {
diff --git a/pkgs/servers/sql/postgresql/15.nix b/pkgs/servers/sql/postgresql/15.nix
index dc922d13752b..df6e67b1f846 100644
--- a/pkgs/servers/sql/postgresql/15.nix
+++ b/pkgs/servers/sql/postgresql/15.nix
@@ -1,6 +1,6 @@
 {
   version = "15.20";
-  rev = "6a84c5137e820f46f0123276f546eec5b9a56e70";
+  rev = "refs/tags/REL_15_20";
   hash = "sha256-1Ovoo3TVGWYGc97gatchDXZLjtJ8vx096d8sev7fgFo=";
   muslPatches = {
     dont-use-locale-a = {
diff --git a/pkgs/servers/sql/postgresql/16.nix b/pkgs/servers/sql/postgresql/16.nix
index 6444b6b28fad..2d96fba8c3be 100644
--- a/pkgs/servers/sql/postgresql/16.nix
+++ b/pkgs/servers/sql/postgresql/16.nix
@@ -1,6 +1,6 @@
 {
   version = "16.16";
-  rev = "c0534eb02de050ac1035ad7b3ad7c3f02980f153";
+  rev = "refs/tags/REL_16_16";
   hash = "sha256-9vGNkKrv1eiAy/q50pgvQxQQfsI0yCujI5wrwuE+bIk=";
   muslPatches = {
     dont-use-locale-a = {
diff --git a/pkgs/servers/sql/postgresql/17.nix b/pkgs/servers/sql/postgresql/17.nix
index fb395eb45894..9e1710699cd6 100644
--- a/pkgs/servers/sql/postgresql/17.nix
+++ b/pkgs/servers/sql/postgresql/17.nix
@@ -1,6 +1,6 @@
 {
   version = "17.12";
-  rev = "702b3dc86d35bcc08c8e23cffa3c4d9fe9d32c85";
+  rev = "refs/tags/REL_17_12";
   hash = "sha256-+DD+nYTFHwyDW3CIMoeTnCfyxQBXl9gvHlUmo4eOFjo=";
   muslPatches = {
     dont-use-locale-a = {
diff --git a/pkgs/servers/sql/postgresql/18.nix b/pkgs/servers/sql/postgresql/18.nix
index 997c403ef9c9..8c3cd5484f87 100644
--- a/pkgs/servers/sql/postgresql/18.nix
+++ b/pkgs/servers/sql/postgresql/18.nix
@@ -1,6 +1,6 @@
 {
   version = "18.7";
-  rev = "f5c41f6681c910b3f69951bf6fb97c6d74605d25";
+  rev = "refs/tags/REL_18_7";
   hash = "sha256-w4i0GEdrJBn56ZSgn/BsCe3QPAj0wZjl8odggO2cTXI=";
   muslPatches = {
     dont-use-locale-a = {
diff --git a/pkgs/servers/sql/postgresql/19.nix b/pkgs/servers/sql/postgresql/19.nix
index b778a97b388c..e481440e1ee5 100644
--- a/pkgs/servers/sql/postgresql/19.nix
+++ b/pkgs/servers/sql/postgresql/19.nix
@@ -1,6 +1,6 @@
 {
   version = "19rc2";
-  rev = "dffcca2e3c81178c64d4c1f44543a3507d0b7508";
+  rev = "refs/tags/REL_19_RC2";
   hash = "sha256-udWcl8t/OTBVfhpb10+qBQhB5MNbCrnFQtPMbYuV008=";
   muslPatches = {
     dont-use-locale-a = {
