From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jupyter-repo2docker: 2025.12.0 -> 2026.04.0
Date: Wed, 29 Apr 2026 23:37:04 +0000
Message-ID: <514893.patch.dc97f1f242a8@nixpkgs.nixlore.dev>
In-Reply-To: <514893@nixpkgs.nixlore.dev>
References: <514893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514893/commits/dc97f1f242a87ef66f7bcb3175d318fd495d582f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jupyter-repo2docker/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jupyter-repo2docker/default.nix b/pkgs/development/python-modules/jupyter-repo2docker/default.nix
index f432f78011ab..4261bd04a6ac 100644
--- a/pkgs/development/python-modules/jupyter-repo2docker/default.nix
+++ b/pkgs/development/python-modules/jupyter-repo2docker/default.nix
@@ -21,14 +21,14 @@
 
 buildPythonPackage rec {
   pname = "jupyter-repo2docker";
-  version = "2025.12.0";
+  version = "2026.04.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jupyterhub";
     repo = "repo2docker";
     tag = version;
-    hash = "sha256-9ZRew9DspRENxhqpWFTSdP8KcQQHA4vMMECLikt+nsw=";
+    hash = "sha256-6atgsiCbT1qwxoMaPaHgwP0tilQDVkH9QCjwpEAOzg4=";
   };
 
   build-system = [
