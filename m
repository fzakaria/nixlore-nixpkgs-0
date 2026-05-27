From: "Chenglun Hu" <chenglunhu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mprocs: 0.9.2 -> 0.9.3
Date: Wed, 27 May 2026 01:38:43 +0000
Message-ID: <524660.patch.4fbc4604f8d2@nixpkgs.nixlore.dev>
In-Reply-To: <524660@nixpkgs.nixlore.dev>
References: <524660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524660/commits/4fbc4604f8d25feb85846d1f6842853361f84a9c
X-GitHub-Login: hclsys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mprocs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mp/mprocs/package.nix b/pkgs/by-name/mp/mprocs/package.nix
index f6b04bf56f53..3b3549a8cafa 100644
--- a/pkgs/by-name/mp/mprocs/package.nix
+++ b/pkgs/by-name/mp/mprocs/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mprocs";
-  version = "0.9.2";
+  version = "0.9.3";
 
   src = fetchFromGitHub {
     owner = "pvolok";
     repo = "mprocs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-UZFFeaesT71UQHPjiG2w5O2Ulyt86OVuFw7i3A7b91I=";
+    hash = "sha256-ciYvdmSGNz256VnVGIu3DnW7IyKJmBTZVRLPAkbaICI=";
   };
 
-  cargoHash = "sha256-htgl0zh73oHXbc9E90xtb5jM8zhXvSJCE9DBhd1SH2E=";
+  cargoHash = "sha256-HO9C/Ch9E2kjcWbV/hMcx74/iCFimBxCYXPl04S+ZFo=";
 
   nativeInstallCheckInputs = [
     versionCheckHook
