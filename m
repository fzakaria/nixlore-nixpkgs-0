From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sorl-thumbnail: 12.11.0 -> 13.5.0
Date: Sun, 25 Jan 2026 01:10:54 +0000
Message-ID: <483519.patch.70a7d8d99c27@nixpkgs.nixlore.dev>
In-Reply-To: <483519@nixpkgs.nixlore.dev>
References: <483519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483519/commits/70a7d8d99c276af52411a8de757d5b352434d2f1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sorl-thumbnail/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sorl-thumbnail/default.nix b/pkgs/development/python-modules/sorl-thumbnail/default.nix
index e2fe2bc7b675..3fdb34ee2e81 100644
--- a/pkgs/development/python-modules/sorl-thumbnail/default.nix
+++ b/pkgs/development/python-modules/sorl-thumbnail/default.nix
@@ -9,13 +9,13 @@
 
 buildPythonPackage rec {
   pname = "sorl-thumbnail";
-  version = "12.11.0";
+  version = "13.5.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "sorl_thumbnail";
     inherit version;
-    hash = "sha256-GRuJwn7LQLXCo1VJ1VfRfEhBxq/0ObLhe5OLke6kY7M=";
+    hash = "sha256-fPN+ZoRJIs9FTQRkAHJ0DerHzkqY2132Ls1bxNnGGTc=";
   };
 
   build-system = [
