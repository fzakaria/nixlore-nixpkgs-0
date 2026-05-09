From: "Tobias Cohen" <tobi@tobico.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deskflow: 1.25.0 -> 1.26.0
Date: Sat, 09 May 2026 06:55:52 +0000
Message-ID: <518292.patch.d67fcfffd9d7@nixpkgs.nixlore.dev>
In-Reply-To: <518292@nixpkgs.nixlore.dev>
References: <518292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518292/commits/d67fcfffd9d7a5ef11d9eee5f60b27af8ab12206
X-GitHub-Login: tobico
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deskflow/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/de/deskflow/package.nix b/pkgs/by-name/de/deskflow/package.nix
index e391c3410856..f159d015d3a3 100644
--- a/pkgs/by-name/de/deskflow/package.nix
+++ b/pkgs/by-name/de/deskflow/package.nix
@@ -32,13 +32,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "deskflow";
-  version = "1.25.0";
+  version = "1.26.0";
 
   src = fetchFromGitHub {
     owner = "deskflow";
     repo = "deskflow";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IclKXYCvYHMK4e1z1efmOHUaJqnmZgofK5r6Ml+i5OI=";
+    hash = "sha256-XcSG47Ysjn+wrJH5DC/XXGXcneXcW7xIhAn6sguuv+s=";
   };
 
   postPatch = ''
