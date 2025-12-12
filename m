From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.pyasn: correct datasrc hash
Date: Fri, 12 Dec 2025 15:43:05 +0000
Message-ID: <470174.patch.5316e355a288@nixpkgs.nixlore.dev>
In-Reply-To: <470174@nixpkgs.nixlore.dev>
References: <470174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470174/commits/5316e355a288179f694ae87416aef1469f97add7
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyasn/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyasn/default.nix b/pkgs/development/python-modules/pyasn/default.nix
index 2bc4003e0ac1..3990b8ed0827 100644
--- a/pkgs/development/python-modules/pyasn/default.nix
+++ b/pkgs/development/python-modules/pyasn/default.nix
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "hadiasghari";
     repo = "pyasn";
     rev = version;
-    hash = "sha256-R7Vi1Mn44Mg3HQLDk9O43MkXXwbLRr/jjVKSHJvgYj0";
+    hash = "sha256-7zpaxDe5qHUy/ekOJLxKawjaPQnByrOVj+m2bsUqfdg=";
   };
 
   postInstall = ''
