From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/59] python3Packages.flashinfer-jit-cache: remove redundant __structuredAttrs
Date: Sun, 08 Nov 2026 00:22:36 +0000
Message-ID: <584769.patch.4b6ea7241a96@nixpkgs.nixlore.dev>
In-Reply-To: <584769@nixpkgs.nixlore.dev>
References: <584769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584769/commits/4b6ea7241a96d1c7f9aaf447394c37ec2143c531
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flashinfer-jit-cache/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/flashinfer-jit-cache/default.nix b/pkgs/development/python-modules/flashinfer-jit-cache/default.nix
index bb4e3a239eeb..77d54dfdc76d 100644
--- a/pkgs/development/python-modules/flashinfer-jit-cache/default.nix
+++ b/pkgs/development/python-modules/flashinfer-jit-cache/default.nix
@@ -32,7 +32,6 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
   # flashinfer requires the exact same version for the jit cache
   inherit (flashinfer-python) version src;
   pyproject = true;
-  __structuredAttrs = true;
 
   postPatch =
     # The FP4 KV dequantization module only supports SM >= 8.0, but is added unconditionally.
