From: "Gaurav Narula" <gaurav_narula2@apple.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] apacheKafka: 4_2: 4.2.1 -> 4.2.2
Date: Sat, 24 Oct 2026 00:10:15 +0000
Message-ID: <578100.patch.d33ab964b387@nixpkgs.nixlore.dev>
In-Reply-To: <578100@nixpkgs.nixlore.dev>
References: <578100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578100/commits/d33ab964b3873c9f088e526be4c631ecff18127f
X-GitHub-Login: gaurav-narula
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/apache-kafka/4_2.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/apache-kafka/4_2.nix b/pkgs/servers/apache-kafka/4_2.nix
index 66a82d08d87d..d65ba120841f 100644
--- a/pkgs/servers/apache-kafka/4_2.nix
+++ b/pkgs/servers/apache-kafka/4_2.nix
@@ -1,5 +1,5 @@
 import ./generic.nix {
-  kafkaVersion = "4.2.1";
+  kafkaVersion = "4.2.2";
   scalaVersion = "2.13";
-  hash = "sha256-z/g5pZlKj9mwJrVU0JhSgHpu+f1NgkbvFRcyYx2knfo=";
+  hash = "sha256-LgZxfMBgOBlErmAvPF4DAt0rnLlT9nFfhD/Uv9Pk1QQ=";
 }
