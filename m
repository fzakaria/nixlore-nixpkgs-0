From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/52] pipx: switch to python3Packages set from python3.pkgs
Date: Mon, 27 Apr 2026 22:09:41 +0000
Message-ID: <514227.patch.49550ef6c28f@nixpkgs.nixlore.dev>
In-Reply-To: <514227@nixpkgs.nixlore.dev>
References: <514227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514227/commits/49550ef6c28fe324a8e27a82834951e7f63b6825
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1ae20757df9d..afdf1acdbd0c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5078,7 +5078,7 @@ with pkgs;
 
   poetryPlugins = recurseIntoAttrs poetry.plugins;
 
-  pipx = with python3.pkgs; toPythonApplication pipx;
+  pipx = with python3Packages; toPythonApplication pipx;
 
   racket-minimal = callPackage ../by-name/ra/racket/minimal.nix {
     stdenv = stdenvAdapters.makeStaticLibraries stdenv;
