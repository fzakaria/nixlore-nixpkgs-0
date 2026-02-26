From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.strawberry-graphql: 0.316.0 -> 0.319.0
Date: Thu, 26 Feb 2026 05:46:57 +0000
Message-ID: <494246.patch.403262607bd7@nixpkgs.nixlore.dev>
In-Reply-To: <494246@nixpkgs.nixlore.dev>
References: <494246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494246/commits/403262607bd7175f0c74fe9e9c0a9e53d6516285
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/strawberry-graphql/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/strawberry-graphql/default.nix b/pkgs/development/python-modules/strawberry-graphql/default.nix
index 7a51e9782a7f..0b6a166da5bb 100644
--- a/pkgs/development/python-modules/strawberry-graphql/default.nix
+++ b/pkgs/development/python-modules/strawberry-graphql/default.nix
@@ -45,14 +45,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "strawberry-graphql";
-  version = "0.316.0";
+  version = "0.319.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "strawberry-graphql";
     repo = "strawberry";
     tag = finalAttrs.version;
-    hash = "sha256-z9ZqIW0DD5/o2nuHqEjcjIaaHMMiT6jRoFddroSPP24=";
+    hash = "sha256-7mbinSIb0AhqMggaziiLCZQBJ0i2G6Dq0ZjGVnFLDiY=";
   };
 
   postPatch = ''
