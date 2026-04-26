From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] burpsuite: 2026.3.2 -> 2026.3.3
Date: Sun, 26 Apr 2026 08:40:50 +0000
Message-ID: <513630.patch.8a99a80431c5@nixpkgs.nixlore.dev>
In-Reply-To: <513630@nixpkgs.nixlore.dev>
References: <513630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513630/commits/8a99a80431c5fe2147f45d7a1ccba81e8841d50f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/burpsuite/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bu/burpsuite/package.nix b/pkgs/by-name/bu/burpsuite/package.nix
index d924788489dd..9ec47c18a156 100644
--- a/pkgs/by-name/bu/burpsuite/package.nix
+++ b/pkgs/by-name/bu/burpsuite/package.nix
@@ -9,20 +9,20 @@
 }:
 
 let
-  version = "2026.3.2";
+  version = "2026.3.3";
 
   product =
     if proEdition then
       {
         productName = "pro";
         productDesktop = "Burp Suite Professional Edition";
-        hash = "sha256-oZGSP19ejP9amfXV89kNDQwxLekZCs7oGKaX/DDHSZM=";
+        hash = "sha256-LX7QwWuHu9ReU58CSU6EOkDSJAHSSQWSFnOJcJZw+CA=";
       }
     else
       {
         productName = "community";
         productDesktop = "Burp Suite Community Edition";
-        hash = "sha256-PuV5XmgdBBkfPS0pc3xENtTUPMpemyHDDOTLVux24Xs=";
+        hash = "sha256-RrYIlbJIi8dpEXlcU6ha4u8vXW/3NLbsb13WFrK5mHU=";
       };
 
   src = fetchurl {
