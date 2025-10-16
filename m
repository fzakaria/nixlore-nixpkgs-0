From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] maintainers/scripts/check-hydra-by-maintainer: correct drv name
Date: Thu, 16 Oct 2025 11:03:46 +0000
Message-ID: <452553.patch.f5a8931ae731@nixpkgs.nixlore.dev>
In-Reply-To: <452553@nixpkgs.nixlore.dev>
References: <452553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452553/commits/f5a8931ae731c82dda56426e422cbb76e65b5ed4
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/check-hydra-by-maintainer.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/maintainers/scripts/check-hydra-by-maintainer.nix b/maintainers/scripts/check-hydra-by-maintainer.nix
index 21d5de48f970..d79a7e19ab1b 100644
--- a/maintainers/scripts/check-hydra-by-maintainer.nix
+++ b/maintainers/scripts/check-hydra-by-maintainer.nix
@@ -47,7 +47,7 @@ let
 
 in
 pkgs.stdenv.mkDerivation {
-  name = "nixpkgs-update-script";
+  name = "check-hydra-by-maintainer";
   buildInputs = [ pkgs.hydra-check ];
   buildCommand = ''
     echo ""
