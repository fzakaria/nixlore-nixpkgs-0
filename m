From: "illustris" <rharikrishnan95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] hbase: 2.5.14 -> 2.5.15, 2.6.5 -> 2.6.6, 3.0.0-beta-1 -> 3.0.0
Date: Sun, 07 Jun 2026 16:13:31 +0000
Message-ID: <529184.patch.f0521b75ad33@nixpkgs.nixlore.dev>
In-Reply-To: <529184@nixpkgs.nixlore.dev>
References: <529184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529184/commits/f0521b75ad33ade1a483e95e948638329f87f3a7
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/hbase/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/servers/hbase/default.nix b/pkgs/servers/hbase/default.nix
index 3b28ff3e4188..8d4cbe9520e0 100644
--- a/pkgs/servers/hbase/default.nix
+++ b/pkgs/servers/hbase/default.nix
@@ -62,18 +62,18 @@ in
     tests.standalone = nixosTests.hbase_2_4;
   };
   hbase_2_5 = common {
-    version = "2.5.14";
-    hash = "sha256-2ZwramW5welrYSGuGe7Z6lmpKdq43hld9X5k09THmjA=";
+    version = "2.5.15";
+    hash = "sha256-oQ0bdIM2PNQD+32QBMmYYIcXzr3ICXoi+sOfj+ckHZA=";
     tests.standalone = nixosTests.hbase_2_5;
   };
   hbase_2_6 = common {
-    version = "2.6.5";
-    hash = "sha256-+ap1ymg925QvM6UDKrc5dQn+Sou4UfUHgXamalgy/CE=";
+    version = "2.6.6";
+    hash = "sha256-y8+/7WQRz4mJYRM8Io3NtL7rFVphHlA8yyEubwir7AA=";
     tests.standalone = nixosTests.hbase2;
   };
   hbase_3_0 = common {
-    version = "3.0.0-beta-1";
-    hash = "sha256-lmeaH2gDP6sBwZpzROKhR2Je7dcrwnq7qlMUh0B5fZs=";
+    version = "3.0.0";
+    hash = "sha256-CeyIoA8jjw7GCPpYtzfO761gu3M5vVV+oy6kp6CnllU=";
     tests.standalone = nixosTests.hbase3;
   };
 }
