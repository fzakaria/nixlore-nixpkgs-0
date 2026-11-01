From: =?utf-8?q?Cl=C3=A9ment?= <git@drawbu.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] htmx-lsp: 0.1.0-unstable-2025-06-14 -> 0.2.0-unstable-2025-10-18
Date: Sun, 01 Nov 2026 11:57:28 +0000
Message-ID: <581722.patch.37fe97949bbc@nixpkgs.nixlore.dev>
In-Reply-To: <581722@nixpkgs.nixlore.dev>
References: <581722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581722/commits/37fe97949bbc87fa934aba751d694f7972d1e6b1
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ht/htmx-lsp/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ht/htmx-lsp/package.nix b/pkgs/by-name/ht/htmx-lsp/package.nix
index 5bfede11ee56..68241e067c77 100644
--- a/pkgs/by-name/ht/htmx-lsp/package.nix
+++ b/pkgs/by-name/ht/htmx-lsp/package.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage {
   pname = "htmx-lsp";
-  version = "0.1.0-unstable-2025-06-14";
+  version = "0.2.0-unstable-2025-10-18";
 
   src = fetchFromGitHub {
     owner = "ThePrimeagen";
     repo = "htmx-lsp";
-    rev = "c45f55b2bf8be2d92489fd6d69a3db07fe5f214b";
-    hash = "sha256-7CAlYYwsanlOCGeY7gYE5Fzk5IEO4hThgINiJmXql7s=";
+    rev = "a05bf01d33710f1e86e3e4165badda9826a7a9bb";
+    hash = "sha256-IX24OeYc/R9DJzWICmk5NL6HXzeAXZWjlyNa1Ehtc/w=";
   };
 
-  cargoHash = "sha256-/ypaTrctJo88DHtF/hv6B0dqB06axd/qKFnuI8zs8KA=";
+  cargoHash = "sha256-Z3t9MJ56k5MYNLLyrKpT8WeWc1+N4IhdhIgxsqjefCc=";
 
   passthru.updateScript = unstableGitUpdater { };
 
