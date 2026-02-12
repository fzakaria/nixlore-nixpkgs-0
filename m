From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tombi: 0.7.27 -> 0.7.28
Date: Thu, 12 Feb 2026 17:50:27 +0000
Message-ID: <489863.patch.2e92738c2de8@nixpkgs.nixlore.dev>
In-Reply-To: <489863@nixpkgs.nixlore.dev>
References: <489863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489863/commits/2e92738c2de897d95da5d75e2ba4f6ed627c9d5b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/tombi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/to/tombi/package.nix b/pkgs/by-name/to/tombi/package.nix
index f9e3f494b503..7fa98e260aec 100644
--- a/pkgs/by-name/to/tombi/package.nix
+++ b/pkgs/by-name/to/tombi/package.nix
@@ -9,19 +9,19 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tombi";
-  version = "0.7.27";
+  version = "0.7.28";
 
   src = fetchFromGitHub {
     owner = "tombi-toml";
     repo = "tombi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5rRHaeUBbhYSZ6Fi6l330SLtpoqxTGErpVUxsaeeWug=";
+    hash = "sha256-K3MB3G/+nN1FgcPiUnQlEArosre5pkZwx5+RgVjOcFM=";
   };
 
   # Tests relies on the presence of network
   doCheck = false;
   cargoBuildFlags = [ "--package tombi-cli" ];
-  cargoHash = "sha256-B5af/Y8ysJ1NTOSsstAR9jS3k7hDbL7vcv+oNwy3HZU=";
+  cargoHash = "sha256-cvFD7Yi2Lu6j8uUlntPapeKgNwiqZkf701JJ3yp3cc0=";
 
   postPatch = ''
     substituteInPlace Cargo.toml \
