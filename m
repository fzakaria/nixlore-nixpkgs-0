From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/38] openpgp-ca: pin nettle_3
Date: Mon, 07 Dec 2026 22:57:57 +0000
Message-ID: <598990.patch.9d5451145c0c@nixpkgs.nixlore.dev>
In-Reply-To: <598990@nixpkgs.nixlore.dev>
References: <598990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598990/commits/9d5451145c0c1ce248723a1c158cbfcf07351d7d
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207225757.MtKBcGSGkXDcUs34Sbiwqu_kFKpxKY50jJdYn4RnC3A@z>

---
 pkgs/by-name/op/openpgp-ca/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openpgp-ca/package.nix b/pkgs/by-name/op/openpgp-ca/package.nix
index 1e310229002f..013b7f9b5b2b 100644
--- a/pkgs/by-name/op/openpgp-ca/package.nix
+++ b/pkgs/by-name/op/openpgp-ca/package.nix
@@ -1,7 +1,7 @@
 {
   fetchFromGitLab,
   lib,
-  nettle,
+  nettle_3,
   nix-update-script,
   rustPlatform,
   pkg-config,
@@ -37,7 +37,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     openssl
     sqlite
     pcsclite
-    nettle
+    nettle_3 # nettle-sys crate via sequoia-openpgp
   ];
 
   # Most tests rely on gnupg being able to write to /run/user
