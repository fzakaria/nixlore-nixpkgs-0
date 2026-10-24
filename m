From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.perplexityai: fix typo
Date: Sat, 24 Oct 2026 20:06:03 +0000
Message-ID: <578483.patch.4efedf3e20cd@nixpkgs.nixlore.dev>
In-Reply-To: <578483@nixpkgs.nixlore.dev>
References: <578483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578483/commits/4efedf3e20cd124a1b1e1eccd49a5240f5b1b08d
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/perplexityai/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/perplexityai/default.nix b/pkgs/development/python-modules/perplexityai/default.nix
index 8847dc148f85..9663b93d1b2c 100644
--- a/pkgs/development/python-modules/perplexityai/default.nix
+++ b/pkgs/development/python-modules/perplexityai/default.nix
@@ -45,7 +45,7 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-/JXcWvKTspVSoRrnHYoyhjZQsOaMZE/Xj1lVI3JKyTQ=";
   };
 
-  # Can't use relaxPythonDeps as this is a version lock in the build system
+  # Can't use pythonRelaxDeps as this is a version lock in the build system
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace-fail '"hatchling==1.26.3"' '"hatchling"'
