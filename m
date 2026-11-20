From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] scdoc: enable strictDeps
Date: Fri, 20 Nov 2026 11:45:16 +0000
Message-ID: <590829.patch.72e842a96947@nixpkgs.nixlore.dev>
In-Reply-To: <590829@nixpkgs.nixlore.dev>
References: <590829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590829/commits/72e842a969475b3ce72b49e315abf241e3f98555
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scdoc/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sc/scdoc/package.nix b/pkgs/by-name/sc/scdoc/package.nix
index 85629dec8123..94c995619f1a 100644
--- a/pkgs/by-name/sc/scdoc/package.nix
+++ b/pkgs/by-name/sc/scdoc/package.nix
@@ -22,6 +22,8 @@ stdenv.mkDerivation (finalAttrs: {
     "dev"
   ];
 
+  strictDeps = true;
+
   makeFlags = [
     "PREFIX=${placeholder "out"}"
   ]
