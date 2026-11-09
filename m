From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 061/100] python3Packages.openexr: update postPatch
Date: Mon, 09 Nov 2026 16:53:02 +0000
Message-ID: <585575.patch.84db2a52c2ce@nixpkgs.nixlore.dev>
In-Reply-To: <585575@nixpkgs.nixlore.dev>
References: <585575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585575/commits/84db2a52c2ceb00129a81e11ed1ad86df3e5c043
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 300de5f2dc21af5e6392ddee3c14cb2691ce627e)
https://hydra.nixos.org/build/355604900/step/4/log/tail
---
 pkgs/development/python-modules/openexr/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/openexr/default.nix b/pkgs/development/python-modules/openexr/default.nix
index 4893fe0ae351..623d77a33671 100644
--- a/pkgs/development/python-modules/openexr/default.nix
+++ b/pkgs/development/python-modules/openexr/default.nix
@@ -18,8 +18,7 @@ buildPythonPackage {
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "==" ">=" \
-      --replace-fail "cmake.targets" "build.targets"
+      --replace-fail "==" ">="
   '';
 
   cmakeFlags = [
