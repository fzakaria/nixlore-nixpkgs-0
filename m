From: "Noah Gitsham" <me@noahgitsham.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] udiskie: add meta.mainProgram
Date: Mon, 13 Jul 2026 15:04:50 +0000
Message-ID: <541489.patch.e6266935b356@nixpkgs.nixlore.dev>
In-Reply-To: <541489@nixpkgs.nixlore.dev>
References: <541489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541489/commits/e6266935b356312ddacac7ba698be1bb0e6844c6
X-GitHub-Login: noahgitsham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ud/udiskie/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ud/udiskie/package.nix b/pkgs/by-name/ud/udiskie/package.nix
index 38dc7ce6849f..3927f5cd282a 100644
--- a/pkgs/by-name/ud/udiskie/package.nix
+++ b/pkgs/by-name/ud/udiskie/package.nix
@@ -108,5 +108,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     '';
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ dotlambda ];
+    mainProgram = "udiskie";
   };
 })
