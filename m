From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/51] sequoia-sq: pin nettle_3
Date: Mon, 07 Dec 2026 22:58:08 +0000
Message-ID: <598990.patch.64efe5262350@nixpkgs.nixlore.dev>
In-Reply-To: <598990@nixpkgs.nixlore.dev>
References: <598990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598990/commits/64efe526235017ba1cceb7b3dc0758d7abaa75de
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/sequoia-sq/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/sequoia-sq/package.nix b/pkgs/by-name/se/sequoia-sq/package.nix
index d308b205ad8a..23177d293058 100644
--- a/pkgs/by-name/se/sequoia-sq/package.nix
+++ b/pkgs/by-name/se/sequoia-sq/package.nix
@@ -1,7 +1,7 @@
 {
   fetchFromGitLab,
   lib,
-  nettle,
+  nettle_3,
   nix-update-script,
   rustPlatform,
   pkg-config,
@@ -43,7 +43,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   # dev-dependencies force crypto-nettle for tests
-  checkInputs = [ nettle ];
+  checkInputs = [ nettle_3 ];
 
   # OpenSSL backend for PQC support
   buildNoDefaultFeatures = true;
