From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rstudio-server: set pname to rstudio-server
Date: Wed, 28 Oct 2026 22:34:21 +0000
Message-ID: <580261.patch.2acd7f1efd57@nixpkgs.nixlore.dev>
In-Reply-To: <580261@nixpkgs.nixlore.dev>
References: <580261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580261/commits/2acd7f1efd57d211bc60246e90668235e8d14115
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rs/rstudio/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/rs/rstudio/package.nix b/pkgs/by-name/rs/rstudio/package.nix
index 94b1be2cc4ca..fe2def50faf0 100644
--- a/pkgs/by-name/rs/rstudio/package.nix
+++ b/pkgs/by-name/rs/rstudio/package.nix
@@ -100,7 +100,7 @@ let
   '';
 in
 stdenv.mkDerivation (finalAttrs: {
-  pname = "rstudio";
+  pname = "rstudio" + lib.optionalString server "-server";
   version = "2026.10.1+239";
 
   src = fetchFromGitHub {
