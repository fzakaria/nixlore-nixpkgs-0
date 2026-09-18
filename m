From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.insightface: 1.0.1 -> 2.1
Date: Fri, 18 Sep 2026 00:35:51 +0000
Message-ID: <564388.patch.970bc035340d@nixpkgs.nixlore.dev>
In-Reply-To: <564388@nixpkgs.nixlore.dev>
References: <564388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564388/commits/970bc035340d8b4d2b9b7ffc26b9ad1e3fa60642
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/insightface/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/insightface/default.nix b/pkgs/development/python-modules/insightface/default.nix
index 95fdb9f918b4..ded8d16cc9c1 100644
--- a/pkgs/development/python-modules/insightface/default.nix
+++ b/pkgs/development/python-modules/insightface/default.nix
@@ -35,14 +35,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "insightface";
-  version = "1.0.1";
+  version = "2.1";
   pyproject = true;
   __structuredAttrs = true;
 
   # No tags on GitHub
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-J68kiRu7pHDLNXOzZqD8yomJ/IUDyfjygejLpv1xYHU=";
+    hash = "sha256-d2y9NrcPXyrhoCYQHPuAOH8LIoCg268HP40+1p9VTgE=";
   };
 
   build-system = [
