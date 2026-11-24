From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] lapack-reference: use tag/hash
Date: Tue, 24 Nov 2026 14:32:00 +0000
Message-ID: <592591.patch.5810b8d6f77e@nixpkgs.nixlore.dev>
In-Reply-To: <592591@nixpkgs.nixlore.dev>
References: <592591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592591/commits/5810b8d6f77e316366015c08f9e75646b7ab7287
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lapack-reference/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/la/lapack-reference/package.nix b/pkgs/by-name/la/lapack-reference/package.nix
index e0d6caca7fc5..7dd3be0fb803 100644
--- a/pkgs/by-name/la/lapack-reference/package.nix
+++ b/pkgs/by-name/la/lapack-reference/package.nix
@@ -17,8 +17,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "Reference-LAPACK";
     repo = "lapack";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-SfKsvZ07v87tFFd9bnkIEdervyX/ucLfs/TOsl08aKQ=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-SfKsvZ07v87tFFd9bnkIEdervyX/ucLfs/TOsl08aKQ=";
   };
 
   nativeBuildInputs = [
