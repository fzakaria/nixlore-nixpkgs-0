From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maestral: 1.9.6 -> 1.9.6.dev1
Date: Wed, 06 May 2026 03:46:29 +0000
Message-ID: <517124.patch.8f329273d425@nixpkgs.nixlore.dev>
In-Reply-To: <517124@nixpkgs.nixlore.dev>
References: <517124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517124/commits/8f329273d4259100075ba187ddf4742a3b6002a6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/maestral/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/maestral/default.nix b/pkgs/development/python-modules/maestral/default.nix
index bb7e36e65961..ebf35cfacf46 100644
--- a/pkgs/development/python-modules/maestral/default.nix
+++ b/pkgs/development/python-modules/maestral/default.nix
@@ -30,14 +30,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "maestral";
-  version = "1.9.6";
+  version = "1.9.6.dev1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "SamSchott";
     repo = "maestral";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mYFiQL4FumJWP2y1u5tIo1CZL027J8/EIYqJQde7G/c=";
+    hash = "sha256-8Oi5UJXzo+Ld/TF0NzHSAMfPPBo2ZZ3JYkNi23WWueg=";
   };
 
   build-system = [ setuptools ];
