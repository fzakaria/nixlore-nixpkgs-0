From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rapidraw: 1.6.7 -> 1.6.9
Date: Thu, 12 Nov 2026 01:31:33 +0000
Message-ID: <586987.patch.14e26fb426ae@nixpkgs.nixlore.dev>
In-Reply-To: <586987@nixpkgs.nixlore.dev>
References: <586987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586987/commits/14e26fb426aea6b9e334b8faa6cf5035a47ae352
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rapidraw/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ra/rapidraw/package.nix b/pkgs/by-name/ra/rapidraw/package.nix
index 3cdf0016c1d0..45f85bda6c56 100644
--- a/pkgs/by-name/ra/rapidraw/package.nix
+++ b/pkgs/by-name/ra/rapidraw/package.nix
@@ -46,16 +46,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rapidraw";
-  version = "1.6.7";
+  version = "1.6.9";
 
   src = fetchFromGitHub {
     owner = "CyberTimon";
     repo = "RapidRAW";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VLIXy6phMtz/DJ+PiyeCgJ3yS7t6M8E95RrRQXuWz08=";
+    hash = "sha256-RzSxarBHJSuzID/Bh60nUZSSHK9/eCzDxRBU5GLSWo8=";
   };
 
-  cargoHash = "sha256-xJTOk1rLj5lA4oIauS9wf009tlx9CVUnsj8YJKn8aqU=";
+  cargoHash = "sha256-C4EjBnqKXKUzPt/SGyimWPP/fc48C9SZgkAVteYo120=";
 
   npmDeps = fetchNpmDeps {
     inherit (finalAttrs) src;
