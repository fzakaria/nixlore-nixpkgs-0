From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.autograd-gamma: use SRI hash format
Date: Wed, 03 Jun 2026 15:00:48 +0000
Message-ID: <527610.patch.2d835e8d7cc2@nixpkgs.nixlore.dev>
In-Reply-To: <527610@nixpkgs.nixlore.dev>
References: <527610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527610/commits/2d835e8d7cc2f84d25bd22500a04e87086f0e4d7
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/autograd-gamma/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/autograd-gamma/default.nix b/pkgs/development/python-modules/autograd-gamma/default.nix
index e6c4398ef2d3..62def06e6af1 100644
--- a/pkgs/development/python-modules/autograd-gamma/default.nix
+++ b/pkgs/development/python-modules/autograd-gamma/default.nix
@@ -17,7 +17,7 @@ buildPythonPackage (finalAttrs: {
     owner = "CamDavidsonPilon";
     repo = "autograd-gamma";
     tag = "v${finalAttrs.version}";
-    sha256 = "0v03gly5k3a1hzb54zpw6409m3riak49qd27hkq2f66ai42ivqz2";
+    hash = "sha256-4uMdBYnKGCfwhEc0nMhUMY+aADH8flLWh0GNWTx9A2w=";
   };
 
   build-system = [ setuptools ];
