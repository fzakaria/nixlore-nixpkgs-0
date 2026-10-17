From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/49] python3Packages.nvidia-resiliency-ext: remove redundant structuredAttrs
Date: Sat, 17 Oct 2026 12:31:36 +0000
Message-ID: <575230.patch.1bcacf99fc82@nixpkgs.nixlore.dev>
In-Reply-To: <575230@nixpkgs.nixlore.dev>
References: <575230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575230/commits/1bcacf99fc824a696f9ce8a410c3dd378f32333d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/nvidia-resiliency-ext/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/nvidia-resiliency-ext/default.nix b/pkgs/development/python-modules/nvidia-resiliency-ext/default.nix
index 7b2306b939a8..07c6be40c727 100644
--- a/pkgs/development/python-modules/nvidia-resiliency-ext/default.nix
+++ b/pkgs/development/python-modules/nvidia-resiliency-ext/default.nix
@@ -48,7 +48,6 @@ buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs
   pname = "nvidia-resiliency-ext";
   version = "0.7.0";
   pyproject = true;
-  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "NVIDIA";
