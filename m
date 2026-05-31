From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/15] picolibc: drop RossSmyth from maintainers
Date: Sun, 31 May 2026 03:18:15 +0000
Message-ID: <526206.patch.6593302ae690@nixpkgs.nixlore.dev>
In-Reply-To: <526206@nixpkgs.nixlore.dev>
References: <526206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526206/commits/6593302ae6905c94bb47e879b592acce6d1dd5e0
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/picolibc/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pi/picolibc/package.nix b/pkgs/by-name/pi/picolibc/package.nix
index 40c4c5c84990..0243c1e0f797 100644
--- a/pkgs/by-name/pi/picolibc/package.nix
+++ b/pkgs/by-name/pi/picolibc/package.nix
@@ -218,7 +218,7 @@ stdenv.mkDerivation (finalAttrs: {
         licenses.bsd2
         licenses.bsd3
       ];
-      maintainers = [ maintainers.RossSmyth ];
+      maintainers = [ ];
       # https://github.com/picolibc/picolibc/tree/db4d0fe5952d5ecd714781e3212d4086d970735a?tab=readme-ov-file#supported-architectures
       platforms = lib.platforms.all;
     };
