From: "SchweGELBin" <abramjannikmichael06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] catppuccin: add SchweGELBin as maintainer
Date: Tue, 07 Oct 2025 12:49:05 +0000
Message-ID: <449495.patch.1eb755cbef9f@nixpkgs.nixlore.dev>
In-Reply-To: <449495@nixpkgs.nixlore.dev>
References: <449495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449495/commits/1eb755cbef9f630c48b0703176be43ffd6b1f8d3
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/catppuccin/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/catppuccin/package.nix b/pkgs/by-name/ca/catppuccin/package.nix
index 00b3d0b3477e..d6ae9a5e091a 100644
--- a/pkgs/by-name/ca/catppuccin/package.nix
+++ b/pkgs/by-name/ca/catppuccin/package.nix
@@ -334,6 +334,9 @@ lib.checkListOfEnum "${pname}: variant" validVariants [ variant ] lib.checkListO
       homepage = "https://catppuccin.com";
       license = lib.licenses.mit;
       platforms = lib.platforms.all;
-      maintainers = [ lib.maintainers.khaneliman ];
+      maintainers = with lib.maintainers; [
+        khaneliman
+        SchweGELBin
+      ];
     };
   }
