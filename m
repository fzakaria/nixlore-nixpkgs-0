From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] python3Packages.torch-c-dlpack-ext: enable __structuredAttrs
Date: Wed, 05 Aug 2026 11:40:29 +0000
Message-ID: <549501.patch.9a2987a6f696@nixpkgs.nixlore.dev>
In-Reply-To: <549501@nixpkgs.nixlore.dev>
References: <549501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549501/commits/9a2987a6f6963dc28dbb04cadbe97425b845cf4a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/torch-c-dlpack-ext/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/torch-c-dlpack-ext/default.nix b/pkgs/development/python-modules/torch-c-dlpack-ext/default.nix
index 07d254591587..1afa0a082cef 100644
--- a/pkgs/development/python-modules/torch-c-dlpack-ext/default.nix
+++ b/pkgs/development/python-modules/torch-c-dlpack-ext/default.nix
@@ -14,6 +14,7 @@ buildPythonPackage (finalAttrs: {
   pname = "torch-c-dlpack-ext";
   inherit (apache-tvm-ffi) version src;
   pyproject = true;
+  __structuredAttrs = true;
 
   sourceRoot = "${finalAttrs.src.name}/addons/torch_c_dlpack_ext";
 
