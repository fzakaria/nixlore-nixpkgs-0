From: "samir" <samirbgno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] auto-changelog: adopt
Date: Sat, 14 Nov 2026 23:58:52 +0000
Message-ID: <588401.patch.c7f81b6274b0@nixpkgs.nixlore.dev>
In-Reply-To: <588401@nixpkgs.nixlore.dev>
References: <588401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588401/commits/c7f81b6274b05a3036eb9d0dafe352cdeac0f77f
X-GitHub-Login: samirbgno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/auto-changelog/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/au/auto-changelog/package.nix b/pkgs/by-name/au/auto-changelog/package.nix
index ed3bf885d9c5..03c80080a0a3 100644
--- a/pkgs/by-name/au/auto-changelog/package.nix
+++ b/pkgs/by-name/au/auto-changelog/package.nix
@@ -55,6 +55,6 @@ buildNpmPackage (finalAttrs: {
     changelog = "https://github.com/cookpete/auto-changelog/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.mit;
     mainProgram = "auto-changelog";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ samirbgno ];
   };
 })
