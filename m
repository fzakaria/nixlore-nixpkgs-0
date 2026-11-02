From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.diffusers: remove redundant __structuredAttrs = true
Date: Mon, 02 Nov 2026 07:54:25 +0000
Message-ID: <582127.patch.6309e90199a2@nixpkgs.nixlore.dev>
In-Reply-To: <582127@nixpkgs.nixlore.dev>
References: <582127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582127/commits/6309e90199a27bb53740f5da85c117235007a07f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/diffusers/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/diffusers/default.nix b/pkgs/development/python-modules/diffusers/default.nix
index 1a9d499ec079..5a8a9a700ec9 100644
--- a/pkgs/development/python-modules/diffusers/default.nix
+++ b/pkgs/development/python-modules/diffusers/default.nix
@@ -44,7 +44,6 @@ buildPythonPackage (finalAttrs: {
   pname = "diffusers";
   version = "0.42.1";
   pyproject = true;
-  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "huggingface";
