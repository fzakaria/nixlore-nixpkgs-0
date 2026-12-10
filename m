From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hcloud: 2.27.0 -> 2.28.0
Date: Thu, 10 Dec 2026 16:36:26 +0000
Message-ID: <600410.patch.2ce4f665041e@nixpkgs.nixlore.dev>
In-Reply-To: <600410@nixpkgs.nixlore.dev>
References: <600410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600410/commits/2ce4f665041e466a3a6119d1abf8be8c5b65c0a2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hcloud/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hcloud/default.nix b/pkgs/development/python-modules/hcloud/default.nix
index 55e69672b560..9081c1cd9e30 100644
--- a/pkgs/development/python-modules/hcloud/default.nix
+++ b/pkgs/development/python-modules/hcloud/default.nix
@@ -10,12 +10,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "hcloud";
-  version = "2.27.0";
+  version = "2.28.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-djbRJDHu0V3lH/rDe8PucNNqfhuStnHOOEvhCKcPZp8=";
+    hash = "sha256-5bVAIaMBNpgYwp48gemYFQ+CbD8hQ1eq8MjXfilnMjk=";
   };
 
   build-system = [ setuptools ];
