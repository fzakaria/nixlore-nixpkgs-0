From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.meshcore-cli: 1.6.9 -> 1.6.10
Date: Mon, 23 Nov 2026 14:35:57 +0000
Message-ID: <592146.patch.f9440943899f@nixpkgs.nixlore.dev>
In-Reply-To: <592146@nixpkgs.nixlore.dev>
References: <592146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592146/commits/f9440943899f6dbbfc00e0749c39b92beb4e1f27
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
