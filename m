From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/38] sequoia-git: pin nettle_3
Date: Mon, 07 Dec 2026 22:57:49 +0000
Message-ID: <598990.patch.cfeac25732a8@nixpkgs.nixlore.dev>
In-Reply-To: <598990@nixpkgs.nixlore.dev>
References: <598990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598990/commits/cfeac25732a8ad3d3fbc924b50bdc5a84a290467
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207225749.DLegm1FZHsIttTs5gxMnHXWUjltbp12G4c5QhThbMQI@z>

---
 pkgs/by-name/se/sequoia-git/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/sequoia-git/package.nix b/pkgs/by-name/se/sequoia-git/package.nix
index b86b4e6b35d2..2e1efa681a5e 100644
--- a/pkgs/by-name/se/sequoia-git/package.nix
+++ b/pkgs/by-name/se/sequoia-git/package.nix
@@ -4,7 +4,7 @@
   rustPlatform,
   fetchFromGitLab,
   openssl,
-  nettle,
+  nettle_3,
   sqlite,
   pkg-config,
   installShellFiles,
@@ -29,7 +29,7 @@ rustPlatform.buildRustPackage (final: {
   buildInputs = [
     libgit2
     openssl.dev
-    nettle.dev
+    nettle_3.dev
     sqlite.dev
   ];
 
