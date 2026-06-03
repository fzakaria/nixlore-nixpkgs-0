From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_rustical:_0.12.15_=E2=86=92_0.12.17?=
Date: Wed, 03 Jun 2026 15:20:12 +0000
Message-ID: <527622.patch.ed7f8377d93c@nixpkgs.nixlore.dev>
In-Reply-To: <527622@nixpkgs.nixlore.dev>
References: <527622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527622/commits/ed7f8377d93c894e055de5d6b23c84e61a692bb1
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rustical/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/rustical/package.nix b/pkgs/by-name/ru/rustical/package.nix
index ba2e9a1aef80..e79ac2ad57a5 100644
--- a/pkgs/by-name/ru/rustical/package.nix
+++ b/pkgs/by-name/ru/rustical/package.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rustical";
-  version = "0.12.15";
+  version = "0.12.17";
 
   src = fetchFromGitHub {
     owner = "lennart-k";
     repo = "rustical";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ll7CFxYpzseYstBLe60VhYgvCYtobWeZ9/trBPTCSMg=";
+    hash = "sha256-MRCJ4VnqCDscoED/ZkLwp38LeF9ciWKwKZZNlLOyxcs=";
   };
 
-  cargoHash = "sha256-eqY5xzlPOlGSqqegTWTHeLR+YJb9l52Ku2yGVfflQkk=";
+  cargoHash = "sha256-I0irTFb5/gPdtuKhM+u78NqVnZ8gfLqW08nvyU3DATY=";
 
   nativeBuildInputs = [ pkg-config ];
 
