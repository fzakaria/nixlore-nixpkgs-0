From: "Sampaio Leal" <sampaioleal14@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stripe-cli: 1.37.2 -> 1.40.8
Date: Sun, 26 Apr 2026 15:46:56 +0000
Message-ID: <513723.patch.728add8fe110@nixpkgs.nixlore.dev>
In-Reply-To: <513723@nixpkgs.nixlore.dev>
References: <513723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513723/commits/728add8fe1108701018c593455ec91dfcd0cfa50
X-GitHub-Login: SampaioLeal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stripe-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stripe-cli/package.nix b/pkgs/by-name/st/stripe-cli/package.nix
index 511b79a82398..4f8c2275f7ab 100644
--- a/pkgs/by-name/st/stripe-cli/package.nix
+++ b/pkgs/by-name/st/stripe-cli/package.nix
@@ -12,7 +12,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "stripe-cli";
-  version = "1.37.2";
+  version = "1.40.8";
 
   # required for tests
   __darwinAllowLocalNetworking = true;
@@ -21,9 +21,9 @@ buildGoModule (finalAttrs: {
     owner = "stripe";
     repo = "stripe-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Hsp90qmwy8D6SpDrgElB0Om6lumtkFjp2e///GEwkuE=";
+    hash = "sha256-VuU9cy1gRb/jXpghlcKB2AYgBPL/27hAKaw1K0gssrU=";
   };
-  vendorHash = "sha256-EDdRgApJ7gv/4ma/IfaHi+jjpTPegsUfqHbvoFMn048=";
+  vendorHash = "sha256-hezLd9H5ewsSC6+ycT86UV7m/2BJzoQUGLjGpuYwmYU=";
 
   nativeBuildInputs = [ installShellFiles ];
 
