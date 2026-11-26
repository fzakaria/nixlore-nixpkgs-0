From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] openstackclient: use default python3
Date: Thu, 26 Nov 2026 21:21:53 +0000
Message-ID: <593855.patch.74eba707ec87@nixpkgs.nixlore.dev>
In-Reply-To: <593855@nixpkgs.nixlore.dev>
References: <593855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593855/commits/74eba707ec8726815e596e0119230e58d49b74d1
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7aff3bab81ca..5b858e234115 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5838,7 +5838,7 @@ with pkgs;
 
   opencv = opencv4;
 
-  openstackclient = with python313Packages; toPythonApplication python-openstackclient;
+  openstackclient = with python3Packages; toPythonApplication python-openstackclient;
   openstackclient-full = openstackclient.overridePythonAttrs (oldAttrs: {
     dependencies = oldAttrs.dependencies ++ oldAttrs.optional-dependencies.cli-plugins;
   });
