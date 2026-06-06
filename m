From: "mert-kurttutan" <kurttutan.mert@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tt-burnin: remove pyluwen dependency relaxation
Date: Sat, 06 Jun 2026 09:01:21 +0000
Message-ID: <528723.patch.2dc8368de4bc@nixpkgs.nixlore.dev>
In-Reply-To: <528723@nixpkgs.nixlore.dev>
References: <528723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528723/commits/2dc8368de4bc2ba5b7e5274c116e867636e7e565
X-GitHub-Login: mert-kurttutan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tt/tt-burnin/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/tt/tt-burnin/package.nix b/pkgs/by-name/tt/tt-burnin/package.nix
index 8e397ff14f1f..646cfcec7333 100644
--- a/pkgs/by-name/tt/tt-burnin/package.nix
+++ b/pkgs/by-name/tt/tt-burnin/package.nix
@@ -16,11 +16,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     hash = "sha256-NI32BerBCuMMulB2fsseeoWI50iklpNqMyTs4BArl2A=";
   };
 
-  # Remove when https://github.com/NixOS/nixpkgs/pull/444714 is merged
-  pythonRelaxDeps = [
-    "pyluwen"
-  ];
-
   build-system = with python3Packages; [
     setuptools
     setuptools-scm
