From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gotify-desktop: 1.5.0 -> 1.5.1
Date: Fri, 23 Oct 2026 01:16:19 +0000
Message-ID: <577605.patch.8f948d454e28@nixpkgs.nixlore.dev>
In-Reply-To: <577605@nixpkgs.nixlore.dev>
References: <577605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577605/commits/8f948d454e28672f325c8901f2e9f4a79ecb8de1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gotify-desktop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gotify-desktop/package.nix b/pkgs/by-name/go/gotify-desktop/package.nix
index abe4d5dae5ed..0ff4dd53a457 100644
--- a/pkgs/by-name/go/gotify-desktop/package.nix
+++ b/pkgs/by-name/go/gotify-desktop/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gotify-desktop";
-  version = "1.5.0";
+  version = "1.5.1";
 
   src = fetchFromGitHub {
     owner = "desbma";
     repo = "gotify-desktop";
     rev = finalAttrs.version;
-    sha256 = "sha256-bKLqe02/KnSjeho7SYAiN2k3YY4XMpjLCZfWJngTIOQ=";
+    sha256 = "sha256-d7JSNkVkOE03C/c1VeqKAbJezr/cCGhqgpA7OsMFhx4=";
   };
 
-  cargoHash = "sha256-IgenG3xPxo4JRzQ/F3pxrYM4KiPU0TfFYc32TDT8rag=";
+  cargoHash = "sha256-l3G3pRfUkfipU/eM5el9AlNTi2YcTC60Woeb7Xi1+r0=";
 
   nativeBuildInputs = [ pkg-config ];
 
