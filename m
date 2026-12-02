From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dosbox-x: 2026.10.01 -> 2026.12.01-ai
Date: Wed, 02 Dec 2026 15:00:32 +0000
Message-ID: <596660.patch.86fa9f2c90db@nixpkgs.nixlore.dev>
In-Reply-To: <596660@nixpkgs.nixlore.dev>
References: <596660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596660/commits/86fa9f2c90db5b001857aec74d054b9352c5e950
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dosbox-x/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/do/dosbox-x/package.nix b/pkgs/by-name/do/dosbox-x/package.nix
index 0d9917f95e6a..e78e3a6dfda0 100644
--- a/pkgs/by-name/do/dosbox-x/package.nix
+++ b/pkgs/by-name/do/dosbox-x/package.nix
@@ -38,13 +38,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "dosbox-x";
-  version = "2026.10.01";
+  version = "2026.12.01-ai";
 
   src = fetchFromGitHub {
     owner = "joncampbell123";
     repo = "dosbox-x";
     rev = "dosbox-x-v${finalAttrs.version}";
-    hash = "sha256-HgR6AAhyX++LSDfT5y6Nl/574PFJwLHDTxPDmgBrckU=";
+    hash = "sha256-hQbiK/mOqcPYudqLRZ/tytXL3pZyPCgyFLFlP56IiN0=";
   };
 
   # sips is unavailable in sandbox, replacing with imagemagick breaks build due to wrong Foundation propagation(?) so don't generate resolution variants
