From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_apacheKafka:_4=5F2:_4.2.0_=E2=86=92_4.2.1?=
Date: Wed, 08 Jul 2026 11:13:43 +0000
Message-ID: <539566.patch.79641744023e@nixpkgs.nixlore.dev>
In-Reply-To: <539566@nixpkgs.nixlore.dev>
References: <539566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539566/commits/79641744023e0f6f429eb48fee0a8ece5bbecc86
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 012b74eb4871942a1972944de9ac5777f1b2540e)
---
 pkgs/servers/apache-kafka/4_2.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/apache-kafka/4_2.nix b/pkgs/servers/apache-kafka/4_2.nix
index 3bd24b89698f..66a82d08d87d 100644
--- a/pkgs/servers/apache-kafka/4_2.nix
+++ b/pkgs/servers/apache-kafka/4_2.nix
@@ -1,5 +1,5 @@
 import ./generic.nix {
-  kafkaVersion = "4.2.0";
+  kafkaVersion = "4.2.1";
   scalaVersion = "2.13";
-  hash = "sha256-ZklCfC0GKQih+guUHY0idPUlNiAvqhsT41RbOVoihfs=";
+  hash = "sha256-z/g5pZlKj9mwJrVU0JhSgHpu+f1NgkbvFRcyYx2knfo=";
 }
