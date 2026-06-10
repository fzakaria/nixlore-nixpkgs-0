From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gmm: 5.4.4 -> 5.6
Date: Wed, 10 Jun 2026 14:21:34 +0000
Message-ID: <530383.patch.589921ea66fa@nixpkgs.nixlore.dev>
In-Reply-To: <530383@nixpkgs.nixlore.dev>
References: <530383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530383/commits/589921ea66fa58ac66462e8678a4d902d1caf0d0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gm/gmm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gm/gmm/package.nix b/pkgs/by-name/gm/gmm/package.nix
index 4868c217987b..2c44e0ae868e 100644
--- a/pkgs/by-name/gm/gmm/package.nix
+++ b/pkgs/by-name/gm/gmm/package.nix
@@ -6,11 +6,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gmm";
-  version = "5.4.4";
+  version = "5.6";
 
   src = fetchurl {
     url = "mirror://savannah/getfem/stable/gmm-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-FesZQwEbkmZaqzsC7PPO3hz4nqFakAb4HyuizWYqoCs=";
+    sha256 = "sha256-k5f8HF3E1Su72vamu3jmPmcq190kGUB0nDxXON44Yas=";
   };
 
   meta = {
