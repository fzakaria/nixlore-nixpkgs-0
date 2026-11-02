From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rcp: 0.40.0 -> 0.41.0
Date: Mon, 02 Nov 2026 19:39:48 +0000
Message-ID: <582375.patch.5ea992c99048@nixpkgs.nixlore.dev>
In-Reply-To: <582375@nixpkgs.nixlore.dev>
References: <582375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582375/commits/5ea992c990487c013e1b6e8b10c5f3e7a7eb50fe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rc/rcp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rc/rcp/package.nix b/pkgs/by-name/rc/rcp/package.nix
index ca936f1f27e9..c2a403e27527 100644
--- a/pkgs/by-name/rc/rcp/package.nix
+++ b/pkgs/by-name/rc/rcp/package.nix
@@ -6,16 +6,16 @@
 
 pkgsStatic.rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rcp";
-  version = "0.40.0";
+  version = "0.41.0";
 
   src = fetchFromGitHub {
     owner = "wykurz";
     repo = "rcp";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-xAuKhgnH5j5NioXDivwpaZFKkkTzGWJglbmVw5koaqE=";
+    hash = "sha256-iC3A+VYo28vD7+fGVxZFNAXd81qaRuzdtlCap2+c3i0=";
   };
 
-  cargoHash = "sha256-hNZhL+kZgm2pX28mKdCgpGyBexI33idlEfPB8OmgGOY=";
+  cargoHash = "sha256-BcAMnjuTuShuGUhYVdErY4RiRXkCmbvQqahd2oLof84=";
 
   # Enable upstream's Nix sandbox test filter without replacing nixpkgs'
   # target-specific Rust flags. Keep this config identical in both phases so
