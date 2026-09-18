From: "novalkun" <43009254+novalkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] genact: add novalkun to maintainers
Date: Fri, 18 Sep 2026 09:15:59 +0000
Message-ID: <564496.patch.8eabd5c50a8e@nixpkgs.nixlore.dev>
In-Reply-To: <564496@nixpkgs.nixlore.dev>
References: <564496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564496/commits/8eabd5c50a8ed7a2754751b0487888ebdf5c58e4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e78a70f4bd5563a82c0d9753e3ecfc78231374b4)
---
 pkgs/by-name/ge/genact/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ge/genact/package.nix b/pkgs/by-name/ge/genact/package.nix
index 4d23549a9005..9a84d046c057 100644
--- a/pkgs/by-name/ge/genact/package.nix
+++ b/pkgs/by-name/ge/genact/package.nix
@@ -36,7 +36,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/svenstaro/genact";
     changelog = "https://github.com/svenstaro/genact/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.novalkun ];
     mainProgram = "genact";
   };
 })
