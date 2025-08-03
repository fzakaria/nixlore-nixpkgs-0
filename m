From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jsonschema-cli: don't use pname in src
Date: Sun, 03 Aug 2025 15:40:35 +0000
Message-ID: <430674.patch.fb67d037a6a3@nixpkgs.nixlore.dev>
In-Reply-To: <430674@nixpkgs.nixlore.dev>
References: <430674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430674/commits/fb67d037a6a3d6b4a4f532648a4e32e5a1747a69
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/js/jsonschema-cli/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/js/jsonschema-cli/package.nix b/pkgs/by-name/js/jsonschema-cli/package.nix
index fbaea316afdb..1bc6f7502428 100644
--- a/pkgs/by-name/js/jsonschema-cli/package.nix
+++ b/pkgs/by-name/js/jsonschema-cli/package.nix
@@ -11,7 +11,8 @@ rustPlatform.buildRustPackage rec {
   version = "0.32.0";
 
   src = fetchCrate {
-    inherit pname version;
+    pname = "jsonschema-cli";
+    inherit version;
     hash = "sha256-ZcavZSHf2eT65f7HbtZmD2mYUtrXEL/l1opXCvdn1O0=";
   };
 
