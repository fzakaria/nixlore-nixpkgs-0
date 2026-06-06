From: "mert-kurttutan" <kurttutan.mert@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tt-burnin: 0.2.4 -> 0.4.0
Date: Sat, 06 Jun 2026 09:01:20 +0000
Message-ID: <528723.patch.aa751c512f4a@nixpkgs.nixlore.dev>
In-Reply-To: <528723@nixpkgs.nixlore.dev>
References: <528723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528723/commits/aa751c512f4a58bf97c712d6dd847cfd88d66e4a
X-GitHub-Login: mert-kurttutan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tt/tt-burnin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tt/tt-burnin/package.nix b/pkgs/by-name/tt/tt-burnin/package.nix
index 84d966a7669e..8e397ff14f1f 100644
--- a/pkgs/by-name/tt/tt-burnin/package.nix
+++ b/pkgs/by-name/tt/tt-burnin/package.nix
@@ -6,14 +6,14 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "tt-burnin";
-  version = "0.2.4";
+  version = "0.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tenstorrent";
     repo = "tt-burnin";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/tnCLhA6zeUkVYhDtdohrZODwHxNTZbnsWgY2Gt16DQ=";
+    hash = "sha256-NI32BerBCuMMulB2fsseeoWI50iklpNqMyTs4BArl2A=";
   };
 
   # Remove when https://github.com/NixOS/nixpkgs/pull/444714 is merged
