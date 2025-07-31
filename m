From: "L0L1P0P1" <behradbadeli@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] added L0L1P0P1 to persepolis maintainers
Date: Thu, 31 Jul 2025 10:33:10 +0000
Message-ID: <429807.patch.a3bca2ecab5b@nixpkgs.nixlore.dev>
In-Reply-To: <429807@nixpkgs.nixlore.dev>
References: <429807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429807/commits/a3bca2ecab5b3b7a49f6b62cfeda25eb22f12056
X-GitHub-Login: L0L1P0P1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/persepolis/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pe/persepolis/package.nix b/pkgs/by-name/pe/persepolis/package.nix
index 4f37c912898c..34c2f9325b62 100644
--- a/pkgs/by-name/pe/persepolis/package.nix
+++ b/pkgs/by-name/pe/persepolis/package.nix
@@ -8,7 +8,6 @@
   meson,
   ninja,
 }:
-
 python3.pkgs.buildPythonApplication rec {
   pname = "persepolis";
   version = "5.2.0";
@@ -60,6 +59,9 @@ python3.pkgs.buildPythonApplication rec {
     mainProgram = "persepolis";
     homepage = "https://persepolisdm.github.io/";
     license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ iFreilicht ];
+    maintainers = with maintainers; [
+      iFreilicht
+      L0L1P0P
+    ];
   };
 }
