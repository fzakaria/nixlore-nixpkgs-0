From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] letsdns: 1.2.1 -> 1.2.2
Date: Mon, 16 Feb 2026 00:34:26 +0000
Message-ID: <490878.patch.9644e8c62105@nixpkgs.nixlore.dev>
In-Reply-To: <490878@nixpkgs.nixlore.dev>
References: <490878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490878/commits/9644e8c621051f2b57851cb676e5828d2e0a6d2c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/letsdns/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/le/letsdns/package.nix b/pkgs/by-name/le/letsdns/package.nix
index 0c49b01d1150..502b291ed63c 100644
--- a/pkgs/by-name/le/letsdns/package.nix
+++ b/pkgs/by-name/le/letsdns/package.nix
@@ -6,7 +6,7 @@
   nix-update-script,
 }:
 let
-  version = "1.2.1";
+  version = "1.2.2";
 in
 python3Packages.buildPythonApplication {
   pname = "letsdns";
@@ -17,7 +17,7 @@ python3Packages.buildPythonApplication {
     owner = "LetsDNS";
     repo = "letsdns";
     tag = version;
-    hash = "sha256-TwGVm7sEOPvUqtvaAuIU/X5W3H4VAC8dskNunt8UO0I=";
+    hash = "sha256-tSr1cjgDq7h9pCP2NXG0MegRYsdvTiG8lSedoTRvp6g=";
   };
 
   build-system = [
