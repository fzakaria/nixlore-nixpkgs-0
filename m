From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] rmlint: use `tag` instead of `rev`
Date: Tue, 09 Jun 2026 14:19:30 +0000
Message-ID: <529961.patch.2c1f05336474@nixpkgs.nixlore.dev>
In-Reply-To: <529961@nixpkgs.nixlore.dev>
References: <529961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529961/commits/2c1f0533647413f3ed2adf71d0dd94eaab6c7bb7
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rm/rmlint/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/rm/rmlint/package.nix b/pkgs/by-name/rm/rmlint/package.nix
index e6840f4ec07a..68c81f4988d9 100644
--- a/pkgs/by-name/rm/rmlint/package.nix
+++ b/pkgs/by-name/rm/rmlint/package.nix
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "sahib";
     repo = "rmlint";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-pOo1YfeqHUU6xyBRFbcj2lX1MHJ+a5Hi31BMC1nYZGo=";
   };
 
