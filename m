From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] meshcore-cli: 1.6.9 -> 1.6.10
Date: Fri, 20 Nov 2026 16:51:49 +0000
Message-ID: <590914.patch.ddd4f56d43c4@nixpkgs.nixlore.dev>
In-Reply-To: <590914@nixpkgs.nixlore.dev>
References: <590914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590914/commits/ddd4f56d43c41bca4be4a923702f71b43bf64430
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/meshcore-cli/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/meshcore-cli/default.nix b/pkgs/development/python-modules/meshcore-cli/default.nix
index a27a640abd27..725cff6dbc8e 100644
--- a/pkgs/development/python-modules/meshcore-cli/default.nix
+++ b/pkgs/development/python-modules/meshcore-cli/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "meshcore-cli";
-  version = "1.6.9";
+  version = "1.6.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "meshcore-dev";
     repo = "meshcore-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FwqlVbhV7bWHaBA9dgr/G8e40q+H07a7PLNxbIHrXas=";
+    hash = "sha256-/ve9nrQ1xuQdwsrAFZC57CwbunHNfze4pBleEZt7G6Y=";
   };
 
   build-system = [ hatchling ];
