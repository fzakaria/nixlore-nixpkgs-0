From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 45/50] python3Packages.sphinxcontrib-spelling: fix hash mismatch error
Date: Tue, 16 Dec 2025 02:20:24 +0000
Message-ID: <471221.patch.2259c3fbe889@nixpkgs.nixlore.dev>
In-Reply-To: <471221@nixpkgs.nixlore.dev>
References: <471221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471221/commits/2259c3fbe8892ce1037bba3f7743701afe4f9265
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sphinxcontrib-spelling/default.nix           | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/sphinxcontrib-spelling/default.nix b/pkgs/development/python-modules/sphinxcontrib-spelling/default.nix
index 5e8e8209be40..29015aa121b0 100644
--- a/pkgs/development/python-modules/sphinxcontrib-spelling/default.nix
+++ b/pkgs/development/python-modules/sphinxcontrib-spelling/default.nix
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     owner = "sphinx-contrib";
     repo = "spelling";
     tag = version;
-    hash = "sha256-gN+FkgIzk7wG/ni+DzaeiePjCiK9k7Jrn2IUDgy8DOg=";
+    hash = "sha256-ek0/d9ubAxYFYsJDzazcTQWel01gxuoW551iVGU9wgw=";
   };
 
   nativeBuildInputs = [
