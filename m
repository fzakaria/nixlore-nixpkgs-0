From: "fmbearmf" <77757734+fmbearmf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tome2: fix build (hash)
Date: Fri, 05 Sep 2025 05:57:57 +0000
Message-ID: <440330.patch.862741488eb5@nixpkgs.nixlore.dev>
In-Reply-To: <440330@nixpkgs.nixlore.dev>
References: <440330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440330/commits/862741488eb502a31d29871e7e8948470f3e387e
X-GitHub-Login: fmbearmf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/tome2/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/to/tome2/package.nix b/pkgs/by-name/to/tome2/package.nix
index d43ec5ca4dcd..914055c95436 100644
--- a/pkgs/by-name/to/tome2/package.nix
+++ b/pkgs/by-name/to/tome2/package.nix
@@ -36,7 +36,7 @@ stdenv.mkDerivation {
     owner = "tome2";
     repo = "tome2";
     rev = "3892fbcb1c2446afcb0c34f59e2a24f78ae672c4";
-    hash = "sha256-E6T5ZnsAzZ4cy2S8WvB0k3W4XGFsiA3TKTCSBqje+tw=";
+    hash = "sha256-OL59zktCJGBHPE8Y89S+OdcnJ/Hj+dGif1DNhePEQXo=";
   };
 
   buildInputs = [
