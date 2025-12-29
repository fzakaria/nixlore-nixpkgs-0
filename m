From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_apacheKafka:_4=5F1:_4.1.0_=E2=86=92_4.1.1?=
Date: Mon, 29 Dec 2025 15:55:19 +0000
Message-ID: <475082.patch.bac5ec35520c@nixpkgs.nixlore.dev>
In-Reply-To: <475082@nixpkgs.nixlore.dev>
References: <475082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475082/commits/bac5ec35520cf6c15e9f98056d110c3507daaa1e
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/apache-kafka/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/apache-kafka/default.nix b/pkgs/servers/apache-kafka/default.nix
index fdda9d510d90..d6eacbe3d130 100644
--- a/pkgs/servers/apache-kafka/default.nix
+++ b/pkgs/servers/apache-kafka/default.nix
@@ -15,9 +15,9 @@
 let
   versionMap = {
     "4_1" = {
-      kafkaVersion = "4.1.0";
+      kafkaVersion = "4.1.1";
       scalaVersion = "2.13";
-      sha256 = "sha256-hbRThHDR3LmNAnMoa/q4cXBlUi5Zfs//zU24OjAhdY4=";
+      sha256 = "sha256-eR6O5plpgtgFWCk2eoA5H5TBvKcymy+7ZYv8IRp3Ry4=";
       jre = jdk17_headless;
       nixosTest = nixosTests.kafka.base.kafka_4_1;
     };
