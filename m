From: "Infinidoge" <infinidoge@inx.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] xonsh.xontribs.xontrib-whole-word-jumping: 0.0.1 -> 0.0.2
Date: Thu, 23 Jul 2026 19:15:05 +0000
Message-ID: <544985.patch.bfda2588fcb3@nixpkgs.nixlore.dev>
In-Reply-To: <544985@nixpkgs.nixlore.dev>
References: <544985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544985/commits/bfda2588fcb371869b388a0d6844455995ef6e40
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../xontribs/xontrib-whole-word-jumping/default.nix      | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/xo/xonsh/xontribs/xontrib-whole-word-jumping/default.nix b/pkgs/by-name/xo/xonsh/xontribs/xontrib-whole-word-jumping/default.nix
index d842525e899f..71e107ab6a26 100644
--- a/pkgs/by-name/xo/xonsh/xontribs/xontrib-whole-word-jumping/default.nix
+++ b/pkgs/by-name/xo/xonsh/xontribs/xontrib-whole-word-jumping/default.nix
@@ -12,21 +12,16 @@
 
 buildPythonPackage rec {
   pname = "xontrib-whole-word-jumping";
-  version = "0.0.1";
+  version = "0.0.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "xonsh";
     repo = "xontrib-whole-word-jumping";
     tag = version;
-    hash = "sha256-zLAOGW9prjYDQBDITFNMggn4X1JTyAnVdjkBOH9gXPs=";
+    hash = "sha256-quwtTIPEVcVAyVIE//nNkW0O8gwUT2Adaxr3esoTjh8=";
   };
 
-  prePatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail '"xonsh>=0.12.5", ' ""
-  '';
-
   build-system = [
     setuptools
   ];
