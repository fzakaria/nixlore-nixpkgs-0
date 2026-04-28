From: "Minijackson" <minijackson@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] netbox: 4.5.7 -> 4.5.9
Date: Tue, 28 Apr 2026 19:48:21 +0000
Message-ID: <514527.patch.7b252fb4edd2@nixpkgs.nixlore.dev>
In-Reply-To: <514527@nixpkgs.nixlore.dev>
References: <514527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514527/commits/7b252fb4edd20232f4e10719fc6f04fbd156df71
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netbox_4_5/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netbox_4_5/package.nix b/pkgs/by-name/ne/netbox_4_5/package.nix
index 48015feff904..563d23e6b49b 100644
--- a/pkgs/by-name/ne/netbox_4_5/package.nix
+++ b/pkgs/by-name/ne/netbox_4_5/package.nix
@@ -16,14 +16,14 @@ let
 in
 py.pkgs.buildPythonApplication rec {
   pname = "netbox";
-  version = "4.5.7";
+  version = "4.5.9";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "netbox-community";
     repo = "netbox";
     tag = "v${version}";
-    hash = "sha256-8oOlDtTVeKDlaWt3JDy9wc1oUTTJPSoHd5O3YxbE50g=";
+    hash = "sha256-S8/2ZLYhYKBEpz3EGTyQPAPexX4se3MnmaH5aStVEj0=";
   };
 
   patches = [
