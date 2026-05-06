From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.confluent-kafka: 2.13.0 -> 2.14.0-dev11
Date: Wed, 06 May 2026 03:02:18 +0000
Message-ID: <517116.patch.908ff723316a@nixpkgs.nixlore.dev>
In-Reply-To: <517116@nixpkgs.nixlore.dev>
References: <517116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517116/commits/908ff723316a45b567ee30d6bfeb3233ed577fa5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/confluent-kafka/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/confluent-kafka/default.nix b/pkgs/development/python-modules/confluent-kafka/default.nix
index 24e3fd374d86..f69b3fee4fc2 100644
--- a/pkgs/development/python-modules/confluent-kafka/default.nix
+++ b/pkgs/development/python-modules/confluent-kafka/default.nix
@@ -32,14 +32,14 @@
 
 buildPythonPackage rec {
   pname = "confluent-kafka";
-  version = "2.13.0";
+  version = "2.14.0-dev11";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "confluentinc";
     repo = "confluent-kafka-python";
     tag = "v${version}";
-    hash = "sha256-VnZf6YvvpOs9/9uJHJvcmF56Ra9hhsoqrVisDuf+C6w=";
+    hash = "sha256-4a8FRxKgKfVLoWky+tkPZ5oL2Ow1COWB2ulJxZi0YAY=";
   };
 
   buildInputs = [ rdkafka ];
