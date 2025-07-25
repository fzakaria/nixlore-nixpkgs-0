From: "Jasi" <normalc@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] c-intro-and-ref: add normalcea as maintainer
Date: Fri, 25 Jul 2025 01:09:10 +0000
Message-ID: <428197.patch.cf4d3465af0d@nixpkgs.nixlore.dev>
In-Reply-To: <428197@nixpkgs.nixlore.dev>
References: <428197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428197/commits/cf4d3465af0db6384010587a78b67e7e9af36d1c
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/c-/c-intro-and-ref/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/c-/c-intro-and-ref/package.nix b/pkgs/by-name/c-/c-intro-and-ref/package.nix
index bdc17ec47a98..18d99ff9cabb 100644
--- a/pkgs/by-name/c-/c-intro-and-ref/package.nix
+++ b/pkgs/by-name/c-/c-intro-and-ref/package.nix
@@ -65,7 +65,10 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.gnu.org/software/c-intro-and-ref/";
     changelog = "https://git.savannah.nongnu.org/cgit/c-intro-and-ref.git/plain/ChangeLog?id=${finalAttrs.src.rev}";
     license = lib.licenses.fdl13Plus;
-    maintainers = with lib.maintainers; [ rc-zb ];
+    maintainers = with lib.maintainers; [
+      normalcea
+      rc-zb
+    ];
     platforms = lib.platforms.all;
   };
 })
