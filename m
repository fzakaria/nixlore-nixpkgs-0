From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] forgejo-runner: 13.2.0 -> 13.2.1
Date: Fri, 30 Oct 2026 20:12:23 +0000
Message-ID: <581118.patch.5dbb90defe60@nixpkgs.nixlore.dev>
In-Reply-To: <581118@nixpkgs.nixlore.dev>
References: <581118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581118/commits/5dbb90defe60297a6df317c9acb92aa13c6ed655
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://code.forgejo.org/forgejo/runner/releases/tag/v13.2.1
(cherry picked from commit 991d74165b12f6a64e8f4b5cbd36d20bb1b90479)
---
 pkgs/by-name/fo/forgejo-runner/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fo/forgejo-runner/package.nix b/pkgs/by-name/fo/forgejo-runner/package.nix
index 817ef4addd53..0b2dd3f30eea 100644
--- a/pkgs/by-name/fo/forgejo-runner/package.nix
+++ b/pkgs/by-name/fo/forgejo-runner/package.nix
@@ -29,17 +29,17 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "forgejo-runner";
-  version = "13.2.0";
+  version = "13.2.1";
 
   src = fetchFromGitea {
     domain = "code.forgejo.org";
     owner = "forgejo";
     repo = "runner";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-2P3lWzC3yxcyiBltFDC1dwwv8Xx2XxEGSa16MdjnV38=";
+    hash = "sha256-/Cu4Zc00OdvwojfTah6NIH/S0sowGyyh0RXcBmfvi9M=";
   };
 
-  vendorHash = "sha256-iyXO3LYTr4v1OoD9PS5ksEDIkCIq8hgwgtkLR0bzUZg=";
+  vendorHash = "sha256-6ao0x5rPZmyrvvGVLTSTjtrV3UbTqeUeV0OpHDqriHc=";
 
   nativeBuildInputs = [ makeWrapper ];
 
