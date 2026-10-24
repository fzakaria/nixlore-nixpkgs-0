From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.twentemilieu: enable support for darwin
Date: Sat, 24 Oct 2026 22:12:22 +0000
Message-ID: <578537.patch.bd512fbf3998@nixpkgs.nixlore.dev>
In-Reply-To: <578537@nixpkgs.nixlore.dev>
References: <578537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578537/commits/bd512fbf3998a1f4dc9e4218001f49d695285114
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/twentemilieu/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/twentemilieu/default.nix b/pkgs/development/python-modules/twentemilieu/default.nix
index 81e3d5ee1d66..1792fd00d94e 100644
--- a/pkgs/development/python-modules/twentemilieu/default.nix
+++ b/pkgs/development/python-modules/twentemilieu/default.nix
@@ -61,6 +61,8 @@ buildPythonPackage (finalAttrs: {
     "test_cli_structure"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Python client for Twente Milieu";
     homepage = "https://github.com/frenck/python-twentemilieu";
