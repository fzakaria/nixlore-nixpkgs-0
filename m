From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghidra-extensions.lightkeeper: 1.4.1 -> 1.5.0
Date: Sat, 14 Nov 2026 09:16:57 +0000
Message-ID: <588038.patch.77948dc2864f@nixpkgs.nixlore.dev>
In-Reply-To: <588038@nixpkgs.nixlore.dev>
References: <588038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588038/commits/77948dc2864f6adf4cf4eb885d18a6a0bab46cf7
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/ghidra/extensions/lightkeeper/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gh/ghidra/extensions/lightkeeper/default.nix b/pkgs/by-name/gh/ghidra/extensions/lightkeeper/default.nix
index a62c6c171e86..5a7334e767c5 100644
--- a/pkgs/by-name/gh/ghidra/extensions/lightkeeper/default.nix
+++ b/pkgs/by-name/gh/ghidra/extensions/lightkeeper/default.nix
@@ -5,13 +5,13 @@
 }:
 buildGhidraExtension (finalAttrs: {
   pname = "lightkeeper";
-  version = "1.4.1";
+  version = "1.5.0";
 
   src = fetchFromGitHub {
     owner = "WorksButNotTested";
     repo = "lightkeeper";
-    rev = finalAttrs.version;
-    hash = "sha256-UBzGs9PKkGjWDL+12mMXMfNm/vqiKlzs16rWRBnCiTw=";
+    tag = finalAttrs.version;
+    hash = "sha256-iwQA31FUr9pVnqyG29k455024R5uPfIMmN7EY3XfzOU=";
   };
   preConfigure = ''
     cd lightkeeper
