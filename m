From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.scipy-stubs: fix build by updating uv_build pin pattern
Date: Sat, 09 May 2026 18:00:47 +0000
Message-ID: <518454.patch.e313d248e143@nixpkgs.nixlore.dev>
In-Reply-To: <518454@nixpkgs.nixlore.dev>
References: <518454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518454/commits/e313d248e1435b5b010bb10723f143bb887485f8
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scipy-stubs/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/scipy-stubs/default.nix b/pkgs/development/python-modules/scipy-stubs/default.nix
index 9ca5818092a0..8235e21a802c 100644
--- a/pkgs/development/python-modules/scipy-stubs/default.nix
+++ b/pkgs/development/python-modules/scipy-stubs/default.nix
@@ -21,7 +21,7 @@ buildPythonPackage rec {
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "uv_build>=0.9.0,<0.10.0" "uv_build"
+      --replace-fail "uv_build>=0.9.25,<0.10.0" "uv_build"
   '';
 
   build-system = [
