From: "Ben-Miller0" <ben.miller@antimo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] Fixed kicad on wayland
Date: Tue, 12 Aug 2025 15:27:48 +0000
Message-ID: <433119.patch.5ba0ff9e1553@nixpkgs.nixlore.dev>
In-Reply-To: <433119@nixpkgs.nixlore.dev>
References: <433119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433119/commits/5ba0ff9e1553b46550f57d1198234fc2744cbcd2
X-GitHub-Login: Ben-Miller0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/electronics/kicad/versions.nix    | 44 +++++++++----------
 1 file changed, 22 insertions(+), 22 deletions(-)

diff --git a/pkgs/applications/science/electronics/kicad/versions.nix b/pkgs/applications/science/electronics/kicad/versions.nix
index 54117cfa49f0..a33af05999c1 100644
--- a/pkgs/applications/science/electronics/kicad/versions.nix
+++ b/pkgs/applications/science/electronics/kicad/versions.nix
@@ -25,45 +25,45 @@
   };
   "kicad-testing" = {
     kicadVersion = {
-      version =			"9.0-2025-08-12";
+      version = "9.0-2025-08-12";
       src = {
-        rev =			"9292bf6514c5af9033b3d81109bc8fa8975f9646";
-        sha256 =		"1s8vlhha3q7n9k9xvb212nwszm82bd98crk64s8gs5c8j9z6g6ys";
+        rev = "9292bf6514c5af9033b3d81109bc8fa8975f9646";
+        sha256 = "1s8vlhha3q7n9k9xvb212nwszm82bd98crk64s8gs5c8j9z6g6ys";
       };
     };
     libVersion = {
-      version =			"9.0-2025-08-12";
+      version = "9.0-2025-08-12";
       libSources = {
-        symbols.rev =		"77ee421d180de82fce2d8c00f1b13a9456b43526";
-        symbols.sha256 =	"0r9aimyrv7p4ykqnwb9ac3fd0dv11zmv2ll6qkmm5s875s35hhfl";
-        templates.rev =		"6e651a795134380ac0dc3df1417d11cfab228033";
-        templates.sha256 =	"0zs29zn8qjgxv0w1vyr8yxmj02m8752zagn4vcraqgik46dwg2id";
-        footprints.rev =	"3ef8a3e0691599c633864118a3241e1cbeb873f1";
-        footprints.sha256 =	"1ysnj0973y05nn016hxrghccfv65cas772i369xflay0sns8anqf";
-        packages3d.rev =	"4c91925fde1402cc6da61d97cfb30a3de08d5bb6";
-        packages3d.sha256 =	"0njv4y31k62qhcx0xxcl94p34jgna8z4bs3hwjwzjfmp7ddl2dyx";
+        symbols.rev = "77ee421d180de82fce2d8c00f1b13a9456b43526";
+        symbols.sha256 = "0r9aimyrv7p4ykqnwb9ac3fd0dv11zmv2ll6qkmm5s875s35hhfl";
+        templates.rev = "6e651a795134380ac0dc3df1417d11cfab228033";
+        templates.sha256 = "0zs29zn8qjgxv0w1vyr8yxmj02m8752zagn4vcraqgik46dwg2id";
+        footprints.rev = "3ef8a3e0691599c633864118a3241e1cbeb873f1";
+        footprints.sha256 = "1ysnj0973y05nn016hxrghccfv65cas772i369xflay0sns8anqf";
+        packages3d.rev = "4c91925fde1402cc6da61d97cfb30a3de08d5bb6";
+        packages3d.sha256 = "0njv4y31k62qhcx0xxcl94p34jgna8z4bs3hwjwzjfmp7ddl2dyx";
       };
     };
   };
   "kicad-unstable" = {
     kicadVersion = {
-      version =			"2025-08-12";
+      version = "2025-08-12";
       src = {
-        rev =			"845c67fca31c3f2b88bd5cfd16ff951171617b2f";
-        sha256 =		"146iy4vgr3v29fpwsmv0m3hv22yk460xcx5fq7h01kilgnzb0q6p";
+        rev = "845c67fca31c3f2b88bd5cfd16ff951171617b2f";
+        sha256 = "146iy4vgr3v29fpwsmv0m3hv22yk460xcx5fq7h01kilgnzb0q6p";
       };
     };
     libVersion = {
-      version =			"2025-08-12";
+      version = "2025-08-12";
       libSources = {
-        symbols.rev =		"b025124b0f67c302875525331b939c26f41c8e9b";
-        symbols.sha256 =	"19ryqa0isnvsrq41s3vgfnz1j35jr2pkxydw6caiq8yjz4cddxrk";
+        symbols.rev = "b025124b0f67c302875525331b939c26f41c8e9b";
+        symbols.sha256 = "19ryqa0isnvsrq41s3vgfnz1j35jr2pkxydw6caiq8yjz4cddxrk";
         templates.rev = "3ed4538b0f965d821df63a5fffc4441e723cfe7f";
         templates.sha256 = "0zs29zn8qjgxv0w1vyr8yxmj02m8752zagn4vcraqgik46dwg2id";
-        footprints.rev =	"cd9136d6a2eab8991b68cc5b4757c154bcde5a5e";
-        footprints.sha256 =	"15kdg661pq79npwb4j28hllqrvwygsz5rblzbdishiikysrba8wl";
-        packages3d.rev =	"ac81eb00c35b1de8492e34f0dfe0f7930d462263";
-        packages3d.sha256 =	"17lj3gg7926fs3yy89likpnc8s9h568b1mw2adjnbj68zy57mh4y";
+        footprints.rev = "cd9136d6a2eab8991b68cc5b4757c154bcde5a5e";
+        footprints.sha256 = "15kdg661pq79npwb4j28hllqrvwygsz5rblzbdishiikysrba8wl";
+        packages3d.rev = "ac81eb00c35b1de8492e34f0dfe0f7930d462263";
+        packages3d.sha256 = "17lj3gg7926fs3yy89likpnc8s9h568b1mw2adjnbj68zy57mh4y";
       };
     };
   };
