From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3.pkgs.slob: convert src.hash format
Date: Thu, 23 Oct 2025 17:26:06 +0000
Message-ID: <454973.patch.b363cb180872@nixpkgs.nixlore.dev>
In-Reply-To: <454973@nixpkgs.nixlore.dev>
References: <454973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454973/commits/b363cb180872f10feeefecbe6b0666462dd42743
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/slob/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/slob/default.nix b/pkgs/development/python-modules/slob/default.nix
index 4f2bbbf28ef8..d0fe7dbf5cb9 100644
--- a/pkgs/development/python-modules/slob/default.nix
+++ b/pkgs/development/python-modules/slob/default.nix
@@ -17,7 +17,7 @@ buildPythonPackage {
     owner = "itkach";
     repo = "slob";
     rev = "018588b59999c5c0eb42d6517fdb84036f3880cb";
-    sha256 = "01195hphjnlcvgykw143rf06s6y955sjc1r825a58vhjx7hj54zh";
+    hash = "sha256-8JMi4ekSblRUESgHJnUpyRttgMuDBD7924xaCS8sKQQ=";
   };
 
   propagatedBuildInputs = [ pyicu ];
