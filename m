From: "Pamplemousse" <git@xaviermaso.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Package.brevo-python: 4.0.1 -> 5.0.1
Date: Thu, 13 Aug 2026 12:23:34 +0000
Message-ID: <552271.patch.649431d92bcf@nixpkgs.nixlore.dev>
In-Reply-To: <552271@nixpkgs.nixlore.dev>
References: <552271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552271/commits/649431d92bcf4e015beb464f4a814f11f8b011f2
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/brevo-python/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/brevo-python/default.nix b/pkgs/development/python-modules/brevo-python/default.nix
index 8afbd5fd62c9..c8f0a42a57d0 100644
--- a/pkgs/development/python-modules/brevo-python/default.nix
+++ b/pkgs/development/python-modules/brevo-python/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "brevo-python";
-  version = "4.0.1";
+  version = "5.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "getbrevo";
     repo = "brevo-python";
     tag = "v${version}";
-    hash = "sha256-VoH/ytTuqNrjNMMkuSciai4eD/UHOYCE2ddUx+cbf/c=";
+    hash = "sha256-mn2EVhTmoXhPfxZRWSNSK23ANwIFfvz5FuW5ErTlqrQ=";
   };
 
   build-system = [ poetry-core ];
