From: "DaRacci" <me@racci.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chore: add meta.mainProgram for hacompanion
Date: Tue, 26 Aug 2025 11:27:00 +0000
Message-ID: <437086.patch.bc4588c24515@nixpkgs.nixlore.dev>
In-Reply-To: <437086@nixpkgs.nixlore.dev>
References: <437086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437086/commits/bc4588c24515166dcdaa3d2c1f03c10bd44f1027
X-GitHub-Login: DaRacci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hacompanion/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ha/hacompanion/package.nix b/pkgs/by-name/ha/hacompanion/package.nix
index b0c45b04b531..a17ddc3d9aad 100644
--- a/pkgs/by-name/ha/hacompanion/package.nix
+++ b/pkgs/by-name/ha/hacompanion/package.nix
@@ -27,5 +27,6 @@ buildGoModule rec {
     license = lib.licenses.mit;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ ramblurr ];
+    mainProgram = "hacompanion";
   };
 }
