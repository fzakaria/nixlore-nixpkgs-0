From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/33] telemt: make use of `lib.licenses.mkLicense`
Date: Mon, 28 Sep 2026 21:05:22 +0000
Message-ID: <568021.patch.77e66fdde67b@nixpkgs.nixlore.dev>
In-Reply-To: <568021@nixpkgs.nixlore.dev>
References: <568021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568021/commits/77e66fdde67b15e40098ccac4a75649ba73f47f7
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/telemt/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/telemt/package.nix b/pkgs/by-name/te/telemt/package.nix
index 067e1acf262f..61f999f90459 100644
--- a/pkgs/by-name/te/telemt/package.nix
+++ b/pkgs/by-name/te/telemt/package.nix
@@ -29,12 +29,10 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/telemt/telemt";
     maintainers = with lib.maintainers; [ r4v3n6101 ];
     platforms = lib.platforms.linux;
-    license = {
+    license = lib.licenses.mkLicense {
       # Custom license "based on Apache License 2 principles"
       shortName = "telemt-pl3";
       fullName = "Telemt Public License 3";
-      free = true;
-      redistributable = true;
     };
   };
 }
