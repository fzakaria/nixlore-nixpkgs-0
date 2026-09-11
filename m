From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] memtree: add license
Date: Fri, 11 Sep 2026 04:11:41 +0000
Message-ID: <562128.patch.feae4d66f769@nixpkgs.nixlore.dev>
In-Reply-To: <562128@nixpkgs.nixlore.dev>
References: <562128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562128/commits/feae4d66f76980aa0d80e90e8a029ea598613eb7
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/memtree/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/me/memtree/package.nix b/pkgs/by-name/me/memtree/package.nix
index b504a26bd40e..d504eb29970e 100644
--- a/pkgs/by-name/me/memtree/package.nix
+++ b/pkgs/by-name/me/memtree/package.nix
@@ -46,5 +46,6 @@ python3Packages.buildPythonApplication {
     maintainers = with lib.maintainers; [ nicoo ];
     mainProgram = "memtree";
     platforms = lib.platforms.linux;
+    license = lib.licenses.isc;
   };
 }
