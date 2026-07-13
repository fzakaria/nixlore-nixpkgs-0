From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mdbook-bib: 0.5.2 -> 0.5.3
Date: Mon, 13 Jul 2026 20:28:26 +0000
Message-ID: <541593.patch.d9b034b84710@nixpkgs.nixlore.dev>
In-Reply-To: <541593@nixpkgs.nixlore.dev>
References: <541593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541593/commits/d9b034b8471091ad356917843580fbd504f07b2b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdbook-bib/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/md/mdbook-bib/package.nix b/pkgs/by-name/md/mdbook-bib/package.nix
index 8f6955dbba22..4c6816a923ee 100644
--- a/pkgs/by-name/md/mdbook-bib/package.nix
+++ b/pkgs/by-name/md/mdbook-bib/package.nix
@@ -8,17 +8,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mdbook-bib";
-  version = "0.5.2";
+  version = "0.5.3";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "francisco-perez-sorrosal";
     repo = "mdbook-bib";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xgGJYnOYUuxHs2sXzYKSZd0jLm/x/PoPsNHQcWpXkn8=";
+    hash = "sha256-IhGwVnUYjnwZmZJkt1Z9yFlNcJ2EObnqFHmmfJNco/M=";
   };
 
-  cargoHash = "sha256-QyP+Mw/95NvjaAkr5eoeC49nLXCE9/TMPIWahJayqBQ=";
+  cargoHash = "sha256-A1rOfXZP4rFtLX3pmLwB99FBws1wMotKnMPfqnYW9m0=";
 
   nativeBuildInputs = [
     pkg-config
