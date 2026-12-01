From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typstPackages: set meta.generated to true
Date: Tue, 01 Dec 2026 14:50:57 +0000
Message-ID: <596135.patch.cd71aaf077fd@nixpkgs.nixlore.dev>
In-Reply-To: <596135@nixpkgs.nixlore.dev>
References: <596135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596135/commits/cd71aaf077fdf5f81788d24f5ee32ef1423a1882
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/typst/build-universe-package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ty/typst/build-universe-package.nix b/pkgs/by-name/ty/typst/build-universe-package.nix
index af1e0cf4dbe3..e3ab704a885e 100644
--- a/pkgs/by-name/ty/typst/build-universe-package.nix
+++ b/pkgs/by-name/ty/typst/build-universe-package.nix
@@ -47,6 +47,7 @@ lib.extendMkDerivation {
         license = lib.map (lib.flip lib.getAttr lib.licensesSpdx) license;
         # Sending a bunch of trivial jobs to Hydra is not that great.
         hydraPlatforms = [ ];
+        generated = true;
       }
       // lib.optionalAttrs (homepage != null) { inherit homepage; };
     };
