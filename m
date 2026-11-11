From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rdx: 0.7.0 -> 0.8.0
Date: Wed, 11 Nov 2026 16:11:16 +0000
Message-ID: <586790.patch.3cc634b3d2b0@nixpkgs.nixlore.dev>
In-Reply-To: <586790@nixpkgs.nixlore.dev>
References: <586790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586790/commits/3cc634b3d2b0dc38f45dec4ac739febfd302b024
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rd/rdx/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rd/rdx/package.nix b/pkgs/by-name/rd/rdx/package.nix
index 1d4cf4e769b5..b0c5520691d1 100644
--- a/pkgs/by-name/rd/rdx/package.nix
+++ b/pkgs/by-name/rd/rdx/package.nix
@@ -12,17 +12,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rdx";
-  version = "0.7.0";
+  version = "0.8.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "Ch0pin";
     repo = "rdx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Eu3S4NtRPHczeDJYrAIoqYN0wIeB4JWjL6xqFfS/fZ0=";
+    hash = "sha256-ycLHnqiZ/P1xKC1W0a0aXuy/2bsbM2tBv2pZKDs3RqI=";
   };
 
-  cargoHash = "sha256-TNXmBvrnDUw78Sixv2lZBAlKHsOB9YOvk1YxNbpy6JU=";
+  cargoHash = "sha256-Q32ihQVkgC5tMwf7bXQevi2UQhoUC/encrtlcuJnxiQ=";
 
   nativeBuildInputs = [ pkg-config ];
 
