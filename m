From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] nix-fast-build: remove redundant __structuredAttrs
Date: Thu, 08 Oct 2026 20:47:57 +0000
Message-ID: <571869.patch.48f64ac72756@nixpkgs.nixlore.dev>
In-Reply-To: <571869@nixpkgs.nixlore.dev>
References: <571869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571869/commits/48f64ac72756b4d7c72a7fa1c47de571ba01e700
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-fast-build/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ni/nix-fast-build/package.nix b/pkgs/by-name/ni/nix-fast-build/package.nix
index 9ae53f2d7346..d27f4f3b48e8 100644
--- a/pkgs/by-name/ni/nix-fast-build/package.nix
+++ b/pkgs/by-name/ni/nix-fast-build/package.nix
@@ -11,7 +11,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
   pname = "nix-fast-build";
   version = "2.0.4";
   pyproject = true;
-  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "Mic92";
