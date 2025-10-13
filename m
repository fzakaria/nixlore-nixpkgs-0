From: "mib" <mib@kanp.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ftl-profile-editor: fix description tense
Date: Mon, 13 Oct 2025 14:18:09 +0000
Message-ID: <451682.patch.4234df4c7c7f@nixpkgs.nixlore.dev>
In-Reply-To: <451682@nixpkgs.nixlore.dev>
References: <451682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451682/commits/4234df4c7c7f78ba056330541b579cb253100ecf
X-GitHub-Login: mibmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ft/ftl-profile-editor/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ft/ftl-profile-editor/package.nix b/pkgs/by-name/ft/ftl-profile-editor/package.nix
index bd43a12b6715..bb1defb0ee30 100644
--- a/pkgs/by-name/ft/ftl-profile-editor/package.nix
+++ b/pkgs/by-name/ft/ftl-profile-editor/package.nix
@@ -35,7 +35,7 @@ maven.buildMavenPackage {
   '';
 
   meta = {
-    description = "A 3rd party tool to edit user files for FTL.";
+    description = "3rd party tool to edit user files for FTL.";
     homepage = "https://github.com/Vhati/ftl-profile-editor";
     license = with lib.licenses; gpl2;
     maintainers = with lib.maintainers; [ mib ];
