From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.trakit: 0.4.0 -> 0.5.0
Date: Mon, 23 Nov 2026 13:29:27 +0000
Message-ID: <592124.patch.8d136e39721a@nixpkgs.nixlore.dev>
In-Reply-To: <592124@nixpkgs.nixlore.dev>
References: <592124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592124/commits/8d136e39721aa81db83050666d0aa53b29b1a5c3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/trakit/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/trakit/default.nix b/pkgs/development/python-modules/trakit/default.nix
index c2029477d428..5b7daf130763 100644
--- a/pkgs/development/python-modules/trakit/default.nix
+++ b/pkgs/development/python-modules/trakit/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "trakit";
-  version = "0.4.0";
+  version = "0.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ratoaq2";
     repo = "trakit";
     tag = finalAttrs.version;
-    hash = "sha256-71Y9VLMgIhonJtX4vtj6eXj+2HW0J6fWCAcJZK75GQs=";
+    hash = "sha256-SNnsUJdqHy5YiOxzAFEfvGbVAfwGikw3XQT9v/j6uYw=";
   };
 
   build-system = [ hatchling ];
