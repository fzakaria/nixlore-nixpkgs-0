From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/21] python3Packages.gdstk: remove explicit strictDeps
Date: Fri, 18 Sep 2026 14:02:51 +0000
Message-ID: <564599.patch.022c15b93a0b@nixpkgs.nixlore.dev>
In-Reply-To: <564599@nixpkgs.nixlore.dev>
References: <564599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564599/commits/022c15b93a0b3a92a3dafbd6e69cfa39df614ef3
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gdstk/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/gdstk/default.nix b/pkgs/development/python-modules/gdstk/default.nix
index 47390eb908c4..fef79f206f5b 100644
--- a/pkgs/development/python-modules/gdstk/default.nix
+++ b/pkgs/development/python-modules/gdstk/default.nix
@@ -34,7 +34,6 @@ buildPythonPackage {
   inherit (libgdstk) src version;
 
   pyproject = true;
-  strictDeps = true;
 
   # scikit is supposed to handle the module build
   dontUseCmakeConfigure = true;
