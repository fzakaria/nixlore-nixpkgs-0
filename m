From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] jen: add liberodark to maintainers
Date: Fri, 07 Nov 2025 15:14:55 +0000
Message-ID: <459489.patch.10981b0a872e@nixpkgs.nixlore.dev>
In-Reply-To: <459489@nixpkgs.nixlore.dev>
References: <459489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459489/commits/10981b0a872e11ccdd2faaa4686c71dc0ae0dff9
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jen/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/je/jen/package.nix b/pkgs/by-name/je/jen/package.nix
index 717fc077e55a..dbcfb71f6c39 100644
--- a/pkgs/by-name/je/jen/package.nix
+++ b/pkgs/by-name/je/jen/package.nix
@@ -32,6 +32,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "jen";
     homepage = "https://github.com/whitfin/jen";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ liberodark ];
   };
 })
