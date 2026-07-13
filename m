From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] drawy: enable __structuredAttrs
Date: Mon, 13 Jul 2026 21:33:50 +0000
Message-ID: <541602.patch.47c4a34c6405@nixpkgs.nixlore.dev>
In-Reply-To: <541602@nixpkgs.nixlore.dev>
References: <541602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541602/commits/47c4a34c64055f084e011ff003a4a4569c354f1e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
(cherry picked from commit ef8b0e25d9f7d7bf1f93a3733a4aa64001ffa4c1)
---
 pkgs/by-name/dr/drawy/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/dr/drawy/package.nix b/pkgs/by-name/dr/drawy/package.nix
index eab511a9e02b..64be50840d1c 100644
--- a/pkgs/by-name/dr/drawy/package.nix
+++ b/pkgs/by-name/dr/drawy/package.nix
@@ -22,6 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-Y6CAdHgcCK9lIae+CwqSGml+FAvVzLzyIAKdw85dKmQ=";
   };
 
+  __structuredAttrs = true;
   strictDeps = true;
 
   nativeBuildInputs = [
