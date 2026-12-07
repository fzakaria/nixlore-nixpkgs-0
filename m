From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] framework-tool-tui: 0.8.6 -> 0.9.0
Date: Mon, 07 Dec 2026 01:19:44 +0000
Message-ID: <598540.patch.c81809243600@nixpkgs.nixlore.dev>
In-Reply-To: <598540@nixpkgs.nixlore.dev>
References: <598540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598540/commits/c81809243600f5c26891f3c6f855e9791857c810
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/framework-tool-tui/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fr/framework-tool-tui/package.nix b/pkgs/by-name/fr/framework-tool-tui/package.nix
index 8baa7f2516bd..1e12c4974897 100644
--- a/pkgs/by-name/fr/framework-tool-tui/package.nix
+++ b/pkgs/by-name/fr/framework-tool-tui/package.nix
@@ -8,16 +8,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "framework-tool-tui";
-  version = "0.8.6";
+  version = "0.9.0";
 
   src = fetchFromGitHub {
     owner = "grouzen";
     repo = "framework-tool-tui";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8fnpgO6iOkOldh1LWrk7lgLR51lk5vKC1k9/qbrhuC8=";
+    hash = "sha256-L3rxEt38bKaXOWsWCSTEtgDahaWY3Y/ZO+r7uQ/Nrhg=";
   };
 
-  cargoHash = "sha256-+Baf6BFb8DtRoVBM/P2pVidiq+BA+tWt0XqKYwsSh7o=";
+  cargoHash = "sha256-sTSZk4wlq8Fo5UBMB1+q3ObytrM/06qZK/6PPy5OO8A=";
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
