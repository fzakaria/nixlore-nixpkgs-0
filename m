From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.strawberry-graphql: 0.319.0 -> 0.324.0
Date: Mon, 13 Jul 2026 05:23:16 +0000
Message-ID: <541316.patch.4bd2f6371da2@nixpkgs.nixlore.dev>
In-Reply-To: <541316@nixpkgs.nixlore.dev>
References: <541316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541316/commits/4bd2f6371da2890f99cc9319fd34eb283c382141
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/strawberry-graphql/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/strawberry-graphql/default.nix b/pkgs/development/python-modules/strawberry-graphql/default.nix
index 3bb60345bee4..07f434003990 100644
--- a/pkgs/development/python-modules/strawberry-graphql/default.nix
+++ b/pkgs/development/python-modules/strawberry-graphql/default.nix
@@ -46,14 +46,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "strawberry-graphql";
-  version = "0.319.0";
+  version = "0.324.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "strawberry-graphql";
     repo = "strawberry";
     tag = finalAttrs.version;
-    hash = "sha256-7mbinSIb0AhqMggaziiLCZQBJ0i2G6Dq0ZjGVnFLDiY=";
+    hash = "sha256-mq0Gzl+f0CpMnSvlW4yK0uivsiplR2L8+9HYqhLiUD0=";
   };
 
   postPatch = ''
