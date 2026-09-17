From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.squarify: 0.4.3 -> 0.4.5
Date: Thu, 17 Sep 2026 15:21:19 +0000
Message-ID: <564255.patch.1c985de672d1@nixpkgs.nixlore.dev>
In-Reply-To: <564255@nixpkgs.nixlore.dev>
References: <564255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564255/commits/1c985de672d1586e0deb58ce55ec7396180969e1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/squarify/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/squarify/default.nix b/pkgs/development/python-modules/squarify/default.nix
index 4648e23435d1..4f88a6b6ee37 100644
--- a/pkgs/development/python-modules/squarify/default.nix
+++ b/pkgs/development/python-modules/squarify/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "squarify";
-  version = "0.4.3";
+  version = "0.4.5";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -18,7 +18,7 @@ buildPythonPackage (finalAttrs: {
     owner = "laserson";
     repo = "squarify";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zSv+6xT9H4WyShRnwjjcNMjY19AFlQ6bw9Mh9p2rL08=";
+    hash = "sha256-4c04HXtw5BcdKf+MhwKnYBoMqLlvaxQy2/qCZP6u8bg=";
   };
 
   build-system = [ setuptools ];
