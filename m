From: "Gaurav Narula" <gaurav_narula2@apple.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] apacheKafka: 4_3: 4.3.1 -> 4.3.2
Date: Sat, 24 Oct 2026 00:10:16 +0000
Message-ID: <578100.patch.de19effc7d52@nixpkgs.nixlore.dev>
In-Reply-To: <578100@nixpkgs.nixlore.dev>
References: <578100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578100/commits/de19effc7d5236ae57626b323c7fb75d3925495e
X-GitHub-Login: gaurav-narula
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/apache-kafka/4_3.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/apache-kafka/4_3.nix b/pkgs/servers/apache-kafka/4_3.nix
index 766f40017bc4..306a50534414 100644
--- a/pkgs/servers/apache-kafka/4_3.nix
+++ b/pkgs/servers/apache-kafka/4_3.nix
@@ -1,5 +1,5 @@
 import ./generic.nix {
-  kafkaVersion = "4.3.1";
+  kafkaVersion = "4.3.2";
   scalaVersion = "2.13";
-  hash = "sha256-8Rgyiy0FNJc1DVvv2CwI23/9cQMn/1KUPdXKqhsl2yE=";
+  hash = "sha256-AjpIYJFS2cpiFwlEji23HKCAuWJYRHp9OdJ5jCYqhSY=";
 }
