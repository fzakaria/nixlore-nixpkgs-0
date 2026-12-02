From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gsl: enable strictDeps, structuredAttrs
Date: Wed, 02 Dec 2026 17:57:20 +0000
Message-ID: <596730.patch.0e4aeb281fec@nixpkgs.nixlore.dev>
In-Reply-To: <596730@nixpkgs.nixlore.dev>
References: <596730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596730/commits/0e4aeb281fecbac374271233d73a29e1edbe907d
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gs/gsl/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/gs/gsl/package.nix b/pkgs/by-name/gs/gsl/package.nix
index be0c00c60794..5ea60e0c5a1e 100644
--- a/pkgs/by-name/gs/gsl/package.nix
+++ b/pkgs/by-name/gs/gsl/package.nix
@@ -14,6 +14,9 @@ stdenv.mkDerivation (finalAttrs: {
     "dev"
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchurl {
     url = "mirror://gnu/gsl/gsl-${finalAttrs.version}.tar.gz";
     hash = "sha256-mvdM2fLd6C8265urErbFbkCPL2NfVuCxF8spum3Rsx4=";
