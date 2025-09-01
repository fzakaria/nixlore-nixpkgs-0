From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mkchromecast: 2022-10-31 -> 0.3.8.1-unstable-2025-06-01
Date: Mon, 01 Sep 2025 23:55:04 +0000
Message-ID: <439377.patch.da86b13cf542@nixpkgs.nixlore.dev>
In-Reply-To: <439377@nixpkgs.nixlore.dev>
References: <439377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439377/commits/da86b13cf542e37131359967f8d7a64043cf1f78
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mk/mkchromecast/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mk/mkchromecast/package.nix b/pkgs/by-name/mk/mkchromecast/package.nix
index 9001d3207db8..5312cc6fb976 100644
--- a/pkgs/by-name/mk/mkchromecast/package.nix
+++ b/pkgs/by-name/mk/mkchromecast/package.nix
@@ -23,14 +23,14 @@
 }:
 python3Packages.buildPythonApplication {
   pname = "mkchromecast-unstable";
-  version = "2022-10-31";
+  version = "0.3.8.1-unstable-2025-06-01";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "muammar";
     repo = "mkchromecast";
-    rev = "0de9fd78c4122dec4f184aeae2564790b45fe6dc";
-    hash = "sha256-dxsIcBPrZaXlsfzOEXhYj2qoK5LRducJG2ggMrMMl9Y=";
+    rev = "6e583366ae23b56a33c1ad4ca164e04d64174538";
+    hash = "sha256-CtmOkQAqUNn7+59mWEfAsgtWmGcXD3eE9j2t3sLnXms=";
   };
 
   # Patch up the different paths to icons and stuff that are installed
