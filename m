From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nitypes: 1.1.0 -> 1.2.0.dev0
Date: Tue, 03 Nov 2026 18:20:03 +0000
Message-ID: <582775.patch.f88c8142e217@nixpkgs.nixlore.dev>
In-Reply-To: <582775@nixpkgs.nixlore.dev>
References: <582775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582775/commits/f88c8142e2172d5d06124cc26990eba23af672f4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nitypes/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nitypes/default.nix b/pkgs/development/python-modules/nitypes/default.nix
index 50354c10b3c2..308a0b25453b 100644
--- a/pkgs/development/python-modules/nitypes/default.nix
+++ b/pkgs/development/python-modules/nitypes/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "nitypes";
-  version = "1.1.0";
+  version = "1.2.0.dev0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ni";
     repo = "nitypes-python";
     tag = finalAttrs.version;
-    hash = "sha256-gUHu5Bp9qJGX3gTRVmE5J/86zpcSrlypKBkan9LZY2s=";
+    hash = "sha256-+do+RhBaFnMfVh30VbGyvWej6h8ogxMsK5HgRdxbdnc=";
   };
 
   build-system = [
