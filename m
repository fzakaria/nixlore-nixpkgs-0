From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elan: 4.2.4 -> 4.3.0
Date: Tue, 17 Nov 2026 23:17:40 +0000
Message-ID: <589679.patch.938d5c78685c@nixpkgs.nixlore.dev>
In-Reply-To: <589679@nixpkgs.nixlore.dev>
References: <589679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589679/commits/938d5c78685c59909e09b24c099a7b3dcf02cdd7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/elan/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/el/elan/package.nix b/pkgs/by-name/el/elan/package.nix
index dd206d1e7929..2a4065e601e4 100644
--- a/pkgs/by-name/el/elan/package.nix
+++ b/pkgs/by-name/el/elan/package.nix
@@ -16,16 +16,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "elan";
-  version = "4.2.4";
+  version = "4.3.0";
 
   src = fetchFromGitHub {
     owner = "leanprover";
     repo = "elan";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-HojR0Q8J1nrTk7tA3kcQ8Y3kYzrrl2nAlD0kUo2EgPw=";
+    hash = "sha256-orv3zXRxDfm5eY7zZ3btzJy/dAZUrqaujogud4zbtto=";
   };
 
-  cargoHash = "sha256-dgqIu3SM134g/qLsetOLxed8/gAG8i90IKEy6xnK2rg=";
+  cargoHash = "sha256-lasllf+bLfMRWMh4cnp2EXDm446MJ8G+TT1ZbnrHgfE=";
 
   nativeBuildInputs = [
     pkg-config
