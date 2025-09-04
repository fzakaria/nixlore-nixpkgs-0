From: "olivia" <benmoreosm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eloquent: fix mainProgram
Date: Thu, 04 Sep 2025 16:14:34 +0000
Message-ID: <440199.patch.298e1cc01eb1@nixpkgs.nixlore.dev>
In-Reply-To: <440199@nixpkgs.nixlore.dev>
References: <440199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440199/commits/298e1cc01eb117a587d696556a22219f877c5de2
X-GitHub-Login: aquifolly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/eloquent/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/el/eloquent/package.nix b/pkgs/by-name/el/eloquent/package.nix
index f3364611b620..cca2f7d875ba 100644
--- a/pkgs/by-name/el/eloquent/package.nix
+++ b/pkgs/by-name/el/eloquent/package.nix
@@ -94,7 +94,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/sonnyp/eloquent";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ thtrf ];
-    mainProgram = "eloquent";
+    mainProgram = "re.sonny.Eloquent";
     platforms = lib.platforms.linux;
   };
 })
