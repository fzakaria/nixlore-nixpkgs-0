From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uutils-tar: 0-unstable-2026-06-23 -> 0-unstable-2026-07-02
Date: Sat, 04 Jul 2026 17:10:07 +0000
Message-ID: <538439.patch.686ac4a114ef@nixpkgs.nixlore.dev>
In-Reply-To: <538439@nixpkgs.nixlore.dev>
References: <538439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538439/commits/686ac4a114ef9b2944e94d660dfef5a9a2b42edc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uu/uutils-tar/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/uu/uutils-tar/package.nix b/pkgs/by-name/uu/uutils-tar/package.nix
index 47f69c0a9fbd..3df37c3c7da0 100644
--- a/pkgs/by-name/uu/uutils-tar/package.nix
+++ b/pkgs/by-name/uu/uutils-tar/package.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "uutils-tar";
-  version = "0-unstable-2026-06-23";
+  version = "0-unstable-2026-07-02";
 
   src = fetchFromGitHub {
     owner = "uutils";
     repo = "tar";
-    rev = "ad4e2e31cc9547868dc9137c882db0ea45f89d32";
-    hash = "sha256-p4dkjLwV8SUDGx/atIajYW19+eDgC0AGlHzFOoVHFlA=";
+    rev = "70c59758d0eeb65c097a95df49e455448061ccbc";
+    hash = "sha256-PMsW+p7ps/6eRNuSbzxIDVEgTmHAh0vFjVqSelAfvVE=";
   };
 
-  cargoHash = "sha256-aY0dJaYmpQkeFUcYJDnknwEdopa0Sf1hs4Yux+bSBDo=";
+  cargoHash = "sha256-YBpXvD8hhjlxZHRDv6hsRqqD0Wm8ADDdgOrX1/yziL8=";
 
   cargoBuildFlags = [ "--workspace" ];
 
