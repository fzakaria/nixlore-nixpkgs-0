From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] oci-cli: add missing dependency
Date: Wed, 27 May 2026 12:20:29 +0000
Message-ID: <524819.patch.29f96edb0572@nixpkgs.nixlore.dev>
In-Reply-To: <524819@nixpkgs.nixlore.dev>
References: <524819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524819/commits/29f96edb0572c1f90f7124c11b039282ced09120
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/oci-cli/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/oc/oci-cli/package.nix b/pkgs/by-name/oc/oci-cli/package.nix
index e82b08a14dac..e0203d2097f3 100644
--- a/pkgs/by-name/oc/oci-cli/package.nix
+++ b/pkgs/by-name/oc/oci-cli/package.nix
@@ -62,6 +62,7 @@ py.pkgs.buildPythonApplication (finalAttrs: {
     retrying
     six
     terminaltables
+    urllib3
   ];
 
   pythonRelaxDeps = [
