From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] clanlib: add loongarch64-linux support
Date: Thu, 15 Oct 2026 05:52:07 +0000
Message-ID: <574262.patch.12319cb781fb@nixpkgs.nixlore.dev>
In-Reply-To: <574262@nixpkgs.nixlore.dev>
References: <574262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574262/commits/12319cb781fb1a37887d7bc267e29bd0245cdf19
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clanlib/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cl/clanlib/package.nix b/pkgs/by-name/cl/clanlib/package.nix
index 6cd6b143c93e..f1eb0fac4280 100644
--- a/pkgs/by-name/cl/clanlib/package.nix
+++ b/pkgs/by-name/cl/clanlib/package.nix
@@ -49,6 +49,8 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Cross platform toolkit library with a primary focus on game creation";
     license = lib.licenses.mit;
     maintainers = [ ];
-    platforms = with lib.platforms; lib.intersectLists linux (x86 ++ arm ++ aarch64 ++ riscv);
+    platforms =
+      with lib.platforms;
+      lib.intersectLists linux (x86 ++ arm ++ aarch64 ++ loongarch64 ++ riscv);
   };
 })
