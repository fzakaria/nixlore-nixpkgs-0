From: "conatsera" <austin_conatser@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unicode-emoji: update url path, version, and hashes
Date: Thu, 27 Nov 2025 02:09:48 +0000
Message-ID: <465466.patch.2cff1a5a3047@nixpkgs.nixlore.dev>
In-Reply-To: <465466@nixpkgs.nixlore.dev>
References: <465466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465466/commits/2cff1a5a30478bd6aa99973de6828fd0ac39f879
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.unicode.org/Public/emoji/ReadMe.txt
> Starting with Unicode 17.0.0, the data files for Unicode Emoji are published in https://www.unicode.org/Public/<version>/emoji/

hashes for emoji-sequences.txt and emoji-test.txt have also been updated

(cherry picked from commit a27dc62ce225d9707599a85bc68a4d8eec651105)
---
 pkgs/by-name/un/unicode-emoji/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/un/unicode-emoji/package.nix b/pkgs/by-name/un/unicode-emoji/package.nix
index 84d08627bf89..3ae7f80208f0 100644
--- a/pkgs/by-name/un/unicode-emoji/package.nix
+++ b/pkgs/by-name/un/unicode-emoji/package.nix
@@ -6,7 +6,7 @@
 }:
 
 let
-  version = "17.0";
+  version = "17.0.0";
 
   fetchData =
     { suffix, hash }:
@@ -15,7 +15,7 @@ let
       inherit version;
 
       src = fetchurl {
-        url = "https://www.unicode.org/Public/emoji/${version}/emoji-${suffix}.txt";
+        url = "https://www.unicode.org/Public/${version}/emoji/emoji-${suffix}.txt";
         inherit hash;
       };
 
@@ -35,11 +35,11 @@ let
   srcs = {
     emoji-sequences = fetchData {
       suffix = "sequences";
-      hash = "sha256-M1txywy3BISmMxoXYzGmg+LOafAdZOtAPu5mnE1XA5g=";
+      hash = "sha256-EsyCZ9wzy9Ee0yvPb8XcKtnHp3uuG9+6L0GxubPq2N0=";
     };
     emoji-test = fetchData {
       suffix = "test";
-      hash = "sha256-EYHEVX845REBhFBFD51CV02qiA0TQ9WsYfE0h34+veU=";
+      hash = "sha256-HYqUT4jXlS9+98UWf+88Z5lbyuJFQ5SXECMbA6IBrNo=";
     };
     emoji-zwj-sequences = fetchData {
       suffix = "zwj-sequences";
