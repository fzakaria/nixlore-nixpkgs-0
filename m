From: "Pamplemousse" <git@xaviermaso.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.brevo-python: 5.0.1 -> 5.0.2
Date: Thu, 13 Aug 2026 12:23:35 +0000
Message-ID: <552271.patch.9009876e2364@nixpkgs.nixlore.dev>
In-Reply-To: <552271@nixpkgs.nixlore.dev>
References: <552271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552271/commits/9009876e23647631cac1695003afb2bbf05ab0a1
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/brevo-python/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/brevo-python/default.nix b/pkgs/development/python-modules/brevo-python/default.nix
index c8f0a42a57d0..24aa63b8d222 100644
--- a/pkgs/development/python-modules/brevo-python/default.nix
+++ b/pkgs/development/python-modules/brevo-python/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "brevo-python";
-  version = "5.0.1";
+  version = "5.0.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "getbrevo";
     repo = "brevo-python";
     tag = "v${version}";
-    hash = "sha256-mn2EVhTmoXhPfxZRWSNSK23ANwIFfvz5FuW5ErTlqrQ=";
+    hash = "sha256-L6zRPoiqSNDli0dfBG/wRscRhTBZYXO8nVxyHzq9v70=";
   };
 
   build-system = [ poetry-core ];
