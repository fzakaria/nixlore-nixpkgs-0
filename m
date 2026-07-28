From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] irust: 1.76.2 -> 1.77.1
Date: Tue, 28 Jul 2026 08:05:25 +0000
Message-ID: <546582.patch.05a23e1359c2@nixpkgs.nixlore.dev>
In-Reply-To: <546582@nixpkgs.nixlore.dev>
References: <546582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546582/commits/05a23e1359c2b7b648b339ee1541cfb9879424a5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ir/irust/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ir/irust/package.nix b/pkgs/by-name/ir/irust/package.nix
index 3cd062da85d4..3b15a5a45dc6 100644
--- a/pkgs/by-name/ir/irust/package.nix
+++ b/pkgs/by-name/ir/irust/package.nix
@@ -21,16 +21,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "irust";
-  version = "1.76.2";
+  version = "1.77.1";
 
   src = fetchFromGitHub {
     owner = "sigmaSd";
     repo = "IRust";
     rev = "irust@${finalAttrs.version}";
-    hash = "sha256-bZKFoN6hr/TLTvGAWUXS+S3RnYhdirUeGz30LYbgA7g=";
+    hash = "sha256-wALgAmwpk3jFOyFsieyoeradh0Pyovq7YVh9DqQpyqo=";
   };
 
-  cargoHash = "sha256-lcnKiJCFN/bN/4R6VIhut2Xz3ueYPgXkr4dsYH57d9g=";
+  cargoHash = "sha256-JGuHCKdo2ZbdQipu8UdgJVikE1wQysLtSpX8yFYwMyU=";
 
   nativeBuildInputs = [ makeWrapper ];
 
