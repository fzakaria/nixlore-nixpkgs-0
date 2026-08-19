From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetbrains.ruby-mine: 2026.2 -> 2026.2.2
Date: Wed, 19 Aug 2026 03:28:07 +0000
Message-ID: <554166.patch.50b1ce65123f@nixpkgs.nixlore.dev>
In-Reply-To: <554166@nixpkgs.nixlore.dev>
References: <554166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554166/commits/50b1ce65123fdbf6ef628df5d25ee375e8d7eff1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/jetbrains/ides/ruby-mine.nix         | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/ides/ruby-mine.nix b/pkgs/applications/editors/jetbrains/ides/ruby-mine.nix
index 5bec5678faea..1eed18d935bc 100644
--- a/pkgs/applications/editors/jetbrains/ides/ruby-mine.nix
+++ b/pkgs/applications/editors/jetbrains/ides/ruby-mine.nix
@@ -14,16 +14,16 @@ let
   # update-script-start: urls
   urls = {
     x86_64-linux = {
-      url = "https://download.jetbrains.com/ruby/RubyMine-2026.2.tar.gz";
-      hash = "sha256-k+T5QDCIcuqHWrjhoCGcym/Q9v4YBviacg9rnNFBIRM=";
+      url = "https://download.jetbrains.com/ruby/RubyMine-2026.2.2.tar.gz";
+      hash = "sha256-Z9TbuDpoQCdpJO8rRAJbUmsemTZAuPcbVKJ3LqoulNY=";
     };
     aarch64-linux = {
-      url = "https://download.jetbrains.com/ruby/RubyMine-2026.2-aarch64.tar.gz";
-      hash = "sha256-2T6thTMYAlfb6yJKbpuIyVtj7Af/P3AjQAVl16H35nM=";
+      url = "https://download.jetbrains.com/ruby/RubyMine-2026.2.2-aarch64.tar.gz";
+      hash = "sha256-z4iI1wWHVHM/wcEYGyiJJtlzGU2h9poWMsZNEb1gvN4=";
     };
     aarch64-darwin = {
-      url = "https://download.jetbrains.com/ruby/RubyMine-2026.2-aarch64.dmg";
-      hash = "sha256-rgskPMKLtgPpdSbbENJcE4g75VzqeWPLzxoXqzln67k=";
+      url = "https://download.jetbrains.com/ruby/RubyMine-2026.2.2-aarch64.dmg";
+      hash = "sha256-17XuJNgU2yBsfra62LfjG0HxN6HbdRzdSQUB9vuo4VM=";
     };
   };
   # update-script-end: urls
@@ -37,8 +37,8 @@ jetbrains.mkJetBrainsProduct {
   product = "RubyMine";
 
   # update-script-start: version
-  version = "2026.2";
-  buildNumber = "262.8665.308";
+  version = "2026.2.2";
+  buildNumber = "262.10315.129";
   # update-script-end: version
 
   src = fetchurl (urls.${system} or (throw "Unsupported system: ${system}"));
