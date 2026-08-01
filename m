From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/murmur: Use lib.types.ints.unsigned where it's appropriate
Date: Sat, 01 Aug 2026 04:31:46 +0000
Message-ID: <547969.patch.d5de239545f9@nixpkgs.nixlore.dev>
In-Reply-To: <547969@nixpkgs.nixlore.dev>
References: <547969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547969/commits/d5de239545f91a641406725af8c44dadf82d20e1
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 nixos/modules/services/networking/murmur.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/networking/murmur.nix b/nixos/modules/services/networking/murmur.nix
index 8f72e3c52b84..6b92a61c7be6 100644
--- a/nixos/modules/services/networking/murmur.nix
+++ b/nixos/modules/services/networking/murmur.nix
@@ -101,7 +101,7 @@ in
       };
 
       autobanAttempts = lib.mkOption {
-        type = lib.types.int;
+        type = lib.types.ints.unsigned;
         default = 10;
         description = ''
           Number of attempts a client is allowed to make in
@@ -111,7 +111,7 @@ in
       };
 
       autobanTimeframe = lib.mkOption {
-        type = lib.types.int;
+        type = lib.types.ints.unsigned;
         default = 120;
         description = ''
           Timeframe in which a client can connect without being banned
@@ -120,7 +120,7 @@ in
       };
 
       autobanTime = lib.mkOption {
-        type = lib.types.int;
+        type = lib.types.ints.unsigned;
         default = 300;
         description = "The amount of time an IP ban lasts (in seconds).";
       };
@@ -154,7 +154,7 @@ in
       };
 
       bandwidth = lib.mkOption {
-        type = lib.types.int;
+        type = lib.types.ints.unsigned;
         default = 72000;
         description = ''
           Maximum bandwidth (in bits per second) that clients may send
@@ -163,19 +163,19 @@ in
       };
 
       users = lib.mkOption {
-        type = lib.types.int;
+        type = lib.types.ints.unsigned;
         default = 100;
         description = "Maximum number of concurrent clients allowed.";
       };
 
       textMsgLength = lib.mkOption {
-        type = lib.types.int;
+        type = lib.types.ints.unsigned;
         default = 5000;
         description = "Max length of text messages. Set 0 for no limit.";
       };
 
       imgMsgLength = lib.mkOption {
-        type = lib.types.int;
+        type = lib.types.ints.unsigned;
         default = 131072;
         description = "Max length of image messages. Set 0 for no limit.";
       };
