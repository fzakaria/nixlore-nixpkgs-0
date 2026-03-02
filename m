From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pypika: 0.50.0 -> 0.51.1
Date: Mon, 02 Mar 2026 12:24:36 +0000
Message-ID: <495814.patch.12788b98c6e9@nixpkgs.nixlore.dev>
In-Reply-To: <495814@nixpkgs.nixlore.dev>
References: <495814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495814/commits/12788b98c6e9afa66a776068f7f330d9e22cb3ac
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pypika/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pypika/default.nix b/pkgs/development/python-modules/pypika/default.nix
index 3594aff65d0a..4a40dacfd4a4 100644
--- a/pkgs/development/python-modules/pypika/default.nix
+++ b/pkgs/development/python-modules/pypika/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pypika";
-  version = "0.50.0";
+  version = "0.51.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kayak";
     repo = "pypika";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gjHr4tWy1kL7IxOe5QmH0S/HB+MsF/IOIQcTu3yjv6c=";
+    hash = "sha256-jgHAmAQO6SU80W3lVdEv8a8UftPRlPn1KJfsznLxWbY=";
   };
 
   build-system = [ setuptools ];
