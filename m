From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.torch-geometric: 2.8.0 -> 2.8.0.post1
Date: Tue, 28 Jul 2026 06:39:07 +0000
Message-ID: <546564.patch.f8d12fb72b7c@nixpkgs.nixlore.dev>
In-Reply-To: <546564@nixpkgs.nixlore.dev>
References: <546564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546564/commits/f8d12fb72b7c08b321f575e0d7deac60ef447a49
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/torch-geometric/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/torch-geometric/default.nix b/pkgs/development/python-modules/torch-geometric/default.nix
index 06863712e7c5..dc7b4a57f9c2 100644
--- a/pkgs/development/python-modules/torch-geometric/default.nix
+++ b/pkgs/development/python-modules/torch-geometric/default.nix
@@ -79,7 +79,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "torch-geometric";
-  version = "2.8.0";
+  version = "2.8.0.post1";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -87,7 +87,7 @@ buildPythonPackage (finalAttrs: {
     owner = "pyg-team";
     repo = "pytorch_geometric";
     tag = finalAttrs.version;
-    hash = "sha256-O2W/68DtVimDR4wQb5UVJcqzuZv7GG+CxCj7rqNu9iE=";
+    hash = "sha256-O9Nr+gYTz1t+h9gekukoucZDXNHYCDCIOgjF72YACLc=";
   };
 
   build-system = [
