From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixpkgs-lint: add license
Date: Thu, 10 Sep 2026 23:04:58 +0000
Message-ID: <562020.patch.fa1c91e13685@nixpkgs.nixlore.dev>
In-Reply-To: <562020@nixpkgs.nixlore.dev>
References: <562020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562020/commits/fa1c91e136852ed785dc0719b6227a10f7b3a785
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/nixpkgs-lint.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/maintainers/scripts/nixpkgs-lint.nix b/maintainers/scripts/nixpkgs-lint.nix
index bbe7171d1717..4565d81a8706 100644
--- a/maintainers/scripts/nixpkgs-lint.nix
+++ b/maintainers/scripts/nixpkgs-lint.nix
@@ -39,5 +39,6 @@ stdenv.mkDerivation {
     description = "Utility for Nixpkgs contributors to check Nixpkgs for common errors";
     mainProgram = "nixpkgs-lint";
     platforms = lib.platforms.unix;
+    license = lib.licenses.mit;
   };
 }
