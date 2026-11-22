From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sabiql: 3.0.2 -> 3.1.0
Date: Sun, 22 Nov 2026 23:40:07 +0000
Message-ID: <591908.patch.ec73dcdc9ffd@nixpkgs.nixlore.dev>
In-Reply-To: <591908@nixpkgs.nixlore.dev>
References: <591908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591908/commits/ec73dcdc9ffd04660f6bea6961200b2421209593
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sabiql/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sa/sabiql/package.nix b/pkgs/by-name/sa/sabiql/package.nix
index 3df044820ed0..f0d5542d77cf 100644
--- a/pkgs/by-name/sa/sabiql/package.nix
+++ b/pkgs/by-name/sa/sabiql/package.nix
@@ -14,16 +14,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "sabiql";
-  version = "3.0.2";
+  version = "3.1.0";
 
   src = fetchFromGitHub {
     owner = "riii111";
     repo = "sabiql";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-W0lFUMPqAmflIS3y+T/up7gLAPjxG0jScE0CdXbFq+o=";
+    hash = "sha256-d4btU4LdZntmU4bXRSmnwSkH/Yf8yYKlAC6jrRsvrDI=";
   };
 
-  cargoHash = "sha256-GALe1rV/FXdQdlRorRhYjUEVp4Mp68F8PYE50IKHNQU=";
+  cargoHash = "sha256-KtYaGG/QrprxYHQEQIVGwlHBMxNMVIKLLAWBOwd+I6g=";
 
   # Upstream use latest rust version need to patch use nixpkgs version
   postPatch = ''
