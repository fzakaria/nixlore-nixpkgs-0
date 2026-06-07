From: "illustris" <rharikrishnan95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] hbase: 2.5.15 -> 2.5.16, 2.6.6 -> 2.6.7
Date: Sun, 07 Jun 2026 16:13:32 +0000
Message-ID: <529184.patch.f428e3e5676c@nixpkgs.nixlore.dev>
In-Reply-To: <529184@nixpkgs.nixlore.dev>
References: <529184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529184/commits/f428e3e5676cfaa2ff8b142252a10c4b060e7498
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/hbase/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/hbase/default.nix b/pkgs/servers/hbase/default.nix
index 8d4cbe9520e0..a27cb0849493 100644
--- a/pkgs/servers/hbase/default.nix
+++ b/pkgs/servers/hbase/default.nix
@@ -62,13 +62,13 @@ in
     tests.standalone = nixosTests.hbase_2_4;
   };
   hbase_2_5 = common {
-    version = "2.5.15";
-    hash = "sha256-oQ0bdIM2PNQD+32QBMmYYIcXzr3ICXoi+sOfj+ckHZA=";
+    version = "2.5.16";
+    hash = "sha256-CGfJMwg8vPQtKELd3TLXhOdc30oSFtIXYb/EssK2wKg=";
     tests.standalone = nixosTests.hbase_2_5;
   };
   hbase_2_6 = common {
-    version = "2.6.6";
-    hash = "sha256-y8+/7WQRz4mJYRM8Io3NtL7rFVphHlA8yyEubwir7AA=";
+    version = "2.6.7";
+    hash = "sha256-jea/y4hxyLbX8s74+24o5U4VTc7f2iZLuBPJ9+/A0uU=";
     tests.standalone = nixosTests.hbase2;
   };
   hbase_3_0 = common {
