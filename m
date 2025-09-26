From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] phart: format
Date: Fri, 26 Sep 2025 15:06:43 +0000
Message-ID: <446370.patch.873d2209f99a@nixpkgs.nixlore.dev>
In-Reply-To: <446370@nixpkgs.nixlore.dev>
References: <446370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446370/commits/873d2209f99aaacc5b507cf07717542676edbc67
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/phart/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/phart/default.nix b/pkgs/development/python-modules/phart/default.nix
index 7f437fc3565b..44b60a3f7680 100644
--- a/pkgs/development/python-modules/phart/default.nix
+++ b/pkgs/development/python-modules/phart/default.nix
@@ -29,7 +29,6 @@ buildPythonPackage rec {
   '';
 
   postPatch = ''
-
     # pythonRelaxDeps = true; didn't work
     substituteInPlace pyproject.toml \
       --replace-fail 'hatchling==1.26.3' 'hatchling'
@@ -37,7 +36,6 @@ buildPythonPackage rec {
     # This line makes the cli tool not work, removing it fixes it
     substituteInPlace src/phart/cli.py \
       --replace-fail "renderer.options.use_ascii = args.ascii" ""
-
   '';
 
   dependencies = [
