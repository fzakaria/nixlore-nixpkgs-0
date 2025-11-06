From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.legacy-api-wrap: 1.4.1 -> 1.5
Date: Thu, 06 Nov 2025 05:15:44 +0000
Message-ID: <459041.patch.b23cbb148ada@nixpkgs.nixlore.dev>
In-Reply-To: <459041@nixpkgs.nixlore.dev>
References: <459041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459041/commits/b23cbb148ada6b4ada16622e5be8e95ee5244db9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/legacy-api-wrap/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/legacy-api-wrap/default.nix b/pkgs/development/python-modules/legacy-api-wrap/default.nix
index ce286a520803..b373984b6683 100644
--- a/pkgs/development/python-modules/legacy-api-wrap/default.nix
+++ b/pkgs/development/python-modules/legacy-api-wrap/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "legacy-api-wrap";
-  version = "1.4.1";
+  version = "1.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "flying-sheep";
     repo = "legacy-api-wrap";
     tag = "v${version}";
-    hash = "sha256-ySkhfUyRBd4QS3f46KlaA5NrHxHr+dlkgmD4fGk2KsA=";
+    hash = "sha256-UvOkVNtH3MbD+ExF0dQ+XAfDx9v7YD3GCNUsEaH7zzM=";
   };
 
   build-system = [
