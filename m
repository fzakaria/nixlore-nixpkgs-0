From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] meson: remove redundant __structuredAttrs
Date: Thu, 08 Oct 2026 20:47:48 +0000
Message-ID: <571869.patch.62c8dfe1e120@nixpkgs.nixlore.dev>
In-Reply-To: <571869@nixpkgs.nixlore.dev>
References: <571869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571869/commits/62c8dfe1e120746c75f7abe44f6b796e83a2de07
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/meson/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/me/meson/package.nix b/pkgs/by-name/me/meson/package.nix
index f472a97583b4..c80fd6c6b5f9 100644
--- a/pkgs/by-name/me/meson/package.nix
+++ b/pkgs/by-name/me/meson/package.nix
@@ -19,7 +19,6 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "meson";
   version = "1.12.1";
   pyproject = true;
-  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "mesonbuild";
