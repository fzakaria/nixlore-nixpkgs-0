From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] amqpcat: correct shards.nix
Date: Sun, 18 Oct 2026 02:19:08 +0000
Message-ID: <575465.patch.0227e2f5e625@nixpkgs.nixlore.dev>
In-Reply-To: <575465@nixpkgs.nixlore.dev>
References: <575465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575465/commits/0227e2f5e625ac50b4962793833dc2cd816a101f
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amqpcat/shards.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/am/amqpcat/shards.nix b/pkgs/by-name/am/amqpcat/shards.nix
index 6a867986f252..f9226eb0f119 100644
--- a/pkgs/by-name/am/amqpcat/shards.nix
+++ b/pkgs/by-name/am/amqpcat/shards.nix
@@ -1,8 +1,8 @@
 {
   "amq-protocol" = {
     url = "https://github.com/cloudamqp/amq-protocol.cr.git";
-    rev = "v1.1.15";
-    sha256 = "0zjwhgr1rz1kwrh8qpawqspv8qnyk3khqprhgr4h6gqgckqxkkli";
+    rev = "v1.3.1";
+    sha256 = "1yivaqg3gsr24kngrc7szbx4x0pl0dvwfrcqp2a006aczc2rbgg7";
   };
   "amqp-client" = {
     url = "https://github.com/cloudamqp/amqp-client.cr.git";
