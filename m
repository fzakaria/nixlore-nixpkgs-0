From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nats-py: 2.15.0 -> 2.16.0
Date: Thu, 24 Sep 2026 19:16:22 +0000
Message-ID: <566603.patch.978b5e57cf12@nixpkgs.nixlore.dev>
In-Reply-To: <566603@nixpkgs.nixlore.dev>
References: <566603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566603/commits/978b5e57cf12070e59a02340f4f3bc35cd7a94c6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nats-py/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nats-py/default.nix b/pkgs/development/python-modules/nats-py/default.nix
index ac89b87e5fa9..0fb69e4d3d98 100644
--- a/pkgs/development/python-modules/nats-py/default.nix
+++ b/pkgs/development/python-modules/nats-py/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "nats-py";
-  version = "2.15.0";
+  version = "2.16.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "nats-io";
     repo = "nats.py";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rs+C++g21dKZ6c7L5dJYqWSiv4J8qMGobW7R8icUfVw=";
+    hash = "sha256-4EDK/MXXOiuwLBgZx+3aFLYRoBpLNKTto2ij1+OZb2A=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/nats";
