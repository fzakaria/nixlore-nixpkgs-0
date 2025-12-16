From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/50] python3Packages.propka: fix hash mismatch error
Date: Tue, 16 Dec 2025 02:20:07 +0000
Message-ID: <471221.patch.8abbf15947c1@nixpkgs.nixlore.dev>
In-Reply-To: <471221@nixpkgs.nixlore.dev>
References: <471221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471221/commits/8abbf15947c12f0e0d8185e1e63a9672343afa94
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/propka/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/propka/default.nix b/pkgs/development/python-modules/propka/default.nix
index dc0b9b079764..c4703969c0ea 100644
--- a/pkgs/development/python-modules/propka/default.nix
+++ b/pkgs/development/python-modules/propka/default.nix
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "jensengroup";
     repo = "propka";
     tag = "v${version}";
-    hash = "sha256-EJQqCe4WPOpqsSxxfbTjF0qETpSPYqpixpylweTCjko=";
+    hash = "sha256-L/NhMAJ3IUXEQknNzju0AtL7rZeGzzdU9I4ct6QyXlI=";
   };
 
   nativeBuildInputs = [ setuptools ];
