From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] ell: enable structuredAttrs
Date: Mon, 09 Nov 2026 16:53:13 +0000
Message-ID: <585575.patch.76d2e4278493@nixpkgs.nixlore.dev>
In-Reply-To: <585575@nixpkgs.nixlore.dev>
References: <585575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585575/commits/76d2e427849381e971214b4d394f96be7f997d9c
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/ell/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/el/ell/package.nix b/pkgs/by-name/el/ell/package.nix
index 2890f59dbc36..61bcc69a5ba4 100644
--- a/pkgs/by-name/el/ell/package.nix
+++ b/pkgs/by-name/el/ell/package.nix
@@ -57,6 +57,8 @@ stdenv.mkDerivation (finalAttrs: {
     };
   };
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://git.kernel.org/pub/scm/libs/ell/ell.git";
     description = "Embedded Linux Library";
