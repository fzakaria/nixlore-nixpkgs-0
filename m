From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_apacheKafka:_3=5F9:_3.9.1_=E2=86=92_3.9.2?=
Date: Thu, 12 Mar 2026 23:09:51 +0000
Message-ID: <499401.patch.c8ad136970be@nixpkgs.nixlore.dev>
In-Reply-To: <499401@nixpkgs.nixlore.dev>
References: <499401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499401/commits/c8ad136970be4800b0281ef81117a12385575688
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/apache-kafka/3_9.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/apache-kafka/3_9.nix b/pkgs/servers/apache-kafka/3_9.nix
index ecd0ed75f784..e59ccd11df23 100644
--- a/pkgs/servers/apache-kafka/3_9.nix
+++ b/pkgs/servers/apache-kafka/3_9.nix
@@ -1,5 +1,5 @@
 import ./generic.nix {
-  kafkaVersion = "3.9.1";
+  kafkaVersion = "3.9.2";
   scalaVersion = "2.13";
-  hash = "sha256-3UOZgW5niUbKt2470WhhA1VeabyPKrhobNpxqhW8MaM=";
+  hash = "sha256-1dlRwiSE+aCQiwVWO8gKBC3pd53x4GqJ930nzrX2gyM=";
 }
