From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] telemt: add license
Date: Fri, 11 Sep 2026 00:38:52 +0000
Message-ID: <562049.patch.0776a511e64f@nixpkgs.nixlore.dev>
In-Reply-To: <562049@nixpkgs.nixlore.dev>
References: <562049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562049/commits/0776a511e64fff1b6a1b336876b2d33900b44ed3
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/telemt/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/te/telemt/package.nix b/pkgs/by-name/te/telemt/package.nix
index 74f625fcd631..4f0c59573b70 100644
--- a/pkgs/by-name/te/telemt/package.nix
+++ b/pkgs/by-name/te/telemt/package.nix
@@ -29,5 +29,12 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/telemt/telemt";
     maintainers = with lib.maintainers; [ r4v3n6101 ];
     platforms = lib.platforms.linux;
+    license = {
+      # Custom license "based on Apache License 2 principles"
+      shortName = "telemt-pl3";
+      fullName = "Telemt Public License 3";
+      free = true;
+      redistributable = true;
+    };
   };
 }
