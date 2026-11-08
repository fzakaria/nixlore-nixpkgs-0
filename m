From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 57/59] python3Packages.triton-kernels: remove redundant __structuredAttrs
Date: Sun, 08 Nov 2026 00:23:05 +0000
Message-ID: <584769.patch.89872ea55aa1@nixpkgs.nixlore.dev>
In-Reply-To: <584769@nixpkgs.nixlore.dev>
References: <584769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584769/commits/89872ea55aa1a536835c293994ee0cfe80e12160
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/triton-kernels/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/triton-kernels/default.nix b/pkgs/development/python-modules/triton-kernels/default.nix
index 24e34f23f2d2..b6fc5f606f3c 100644
--- a/pkgs/development/python-modules/triton-kernels/default.nix
+++ b/pkgs/development/python-modules/triton-kernels/default.nix
@@ -24,7 +24,6 @@ buildPythonPackage (finalAttrs: {
   # since its introduction; use Triton's version to tell the releases apart.
   inherit (triton) version;
   pyproject = true;
-  __structuredAttrs = true;
 
   inherit (triton) src;
 
