From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] backintime-common: 1.6.1 -> 1.7.0
Date: Thu, 15 Oct 2026 21:02:33 +0000
Message-ID: <574605.patch.e3e2ebba8d5a@nixpkgs.nixlore.dev>
In-Reply-To: <574605@nixpkgs.nixlore.dev>
References: <574605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574605/commits/e3e2ebba8d5ad18e3dc11f7088da141eb4a27fc8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/backintime-common/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ba/backintime-common/package.nix b/pkgs/by-name/ba/backintime-common/package.nix
index a51e3d091ef4..ce44da4355ab 100644
--- a/pkgs/by-name/ba/backintime-common/package.nix
+++ b/pkgs/by-name/ba/backintime-common/package.nix
@@ -39,13 +39,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "backintime-common";
-  version = "1.6.1";
+  version = "1.7.0";
 
   src = fetchFromGitHub {
     owner = "bit-team";
     repo = "backintime";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/33Lx62S/9RcqrfJumE6/o3KnAObBa3DcmuGkcOXIQE=";
+    hash = "sha256-TLaRJ1HmI476M7XtPJ4sIZnHQ5mV/RPrrjUpoHhoWpw=";
   };
 
   __structuredAttrs = true;
