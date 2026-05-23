From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.viser: set __darwinAllowLocalNetworking
Date: Sat, 23 May 2026 18:01:06 +0000
Message-ID: <523428.patch.65434d480dd7@nixpkgs.nixlore.dev>
In-Reply-To: <523428@nixpkgs.nixlore.dev>
References: <523428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523428/commits/65434d480dd7cda5f83262ae1ead5eba145ce492
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/viser/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/viser/default.nix b/pkgs/development/python-modules/viser/default.nix
index fa41e4ebe274..79f58d481e16 100644
--- a/pkgs/development/python-modules/viser/default.nix
+++ b/pkgs/development/python-modules/viser/default.nix
@@ -171,6 +171,8 @@ buildPythonPackage (finalAttrs: {
     "viser"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     changelog = "https://github.com/viser-project/viser/releases/tag/${finalAttrs.src.tag}";
     description = "Web-based 3D visualization in Python";
