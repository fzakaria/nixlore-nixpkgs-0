From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gi-crystal: add license
Date: Fri, 11 Sep 2026 02:25:50 +0000
Message-ID: <562087.patch.a56571d3132d@nixpkgs.nixlore.dev>
In-Reply-To: <562087@nixpkgs.nixlore.dev>
References: <562087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562087/commits/a56571d3132d60a840bc8b1dd17237d959da63af
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gi-crystal/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gi/gi-crystal/package.nix b/pkgs/by-name/gi/gi-crystal/package.nix
index 6d9959778cbb..d58e802a0ed1 100644
--- a/pkgs/by-name/gi/gi-crystal/package.nix
+++ b/pkgs/by-name/gi/gi-crystal/package.nix
@@ -44,5 +44,6 @@ crystal.buildCrystalPackage rec {
     homepage = "https://github.com/hugopl/gi-crystal";
     mainProgram = "gi-crystal";
     maintainers = with lib.maintainers; [ sund3RRR ];
+    license = lib.licenses.bsd3;
   };
 }
