From: "Alex Martens" <alex@thinglab.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] saleae-logic-2: add meta.changelog
Date: Sat, 30 Aug 2025 17:48:56 +0000
Message-ID: <438683.patch.2270e2ef94da@nixpkgs.nixlore.dev>
In-Reply-To: <438683@nixpkgs.nixlore.dev>
References: <438683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438683/commits/2270e2ef94da01894bdfa5cbda73977262eba39b
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/saleae-logic-2/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sa/saleae-logic-2/package.nix b/pkgs/by-name/sa/saleae-logic-2/package.nix
index 329acb4ac709..3cea47a1a90a 100644
--- a/pkgs/by-name/sa/saleae-logic-2/package.nix
+++ b/pkgs/by-name/sa/saleae-logic-2/package.nix
@@ -70,6 +70,7 @@ appimageTools.wrapType2 {
 
   meta = with lib; {
     homepage = "https://www.saleae.com/";
+    changelog = "https://ideas.saleae.com/f/changelog/";
     description = "Software for Saleae logic analyzers";
     license = licenses.unfree;
     platforms = [ "x86_64-linux" ];
