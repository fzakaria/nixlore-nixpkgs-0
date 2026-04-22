From: "Erik Skytthe" <ers@dbc.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apacheKafka_4_1: 4.1.1 -> 4.1.2 Critical bug fixes: https://downloads.apache.org/kafka/4.1.2/RELEASE_NOTES.html
Date: Wed, 22 Apr 2026 10:58:56 +0000
Message-ID: <512332.patch.57084a1d6fcf@nixpkgs.nixlore.dev>
In-Reply-To: <512332@nixpkgs.nixlore.dev>
References: <512332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512332/commits/57084a1d6fcff288821a667320bc599e529f099f
X-GitHub-Login: eskytthe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/apache-kafka/4_1.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/apache-kafka/4_1.nix b/pkgs/servers/apache-kafka/4_1.nix
index 933054416127..cf78bf39e3e6 100644
--- a/pkgs/servers/apache-kafka/4_1.nix
+++ b/pkgs/servers/apache-kafka/4_1.nix
@@ -1,5 +1,5 @@
 import ./generic.nix {
-  kafkaVersion = "4.1.1";
+  kafkaVersion = "4.1.2";
   scalaVersion = "2.13";
-  hash = "sha256-eR6O5plpgtgFWCk2eoA5H5TBvKcymy+7ZYv8IRp3Ry4=";
+  hash = "sha256-GHleC5qJ3g7YRDrYM2Xib2QHgTr+xP4TnBrLDDNk5tw=";
 }
