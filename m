From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] roxctl: 4.11.7 -> 5.0.0
Date: Mon, 16 Nov 2026 03:54:40 +0000
Message-ID: <588877.patch.7ab80bd89c0a@nixpkgs.nixlore.dev>
In-Reply-To: <588877@nixpkgs.nixlore.dev>
References: <588877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588877/commits/7ab80bd89c0a3cc19ef3e6a9b85c7e4e33a0d01a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/roxctl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ro/roxctl/package.nix b/pkgs/by-name/ro/roxctl/package.nix
index 732d31e32296..4ec416252286 100644
--- a/pkgs/by-name/ro/roxctl/package.nix
+++ b/pkgs/by-name/ro/roxctl/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "roxctl";
-  version = "4.11.7";
+  version = "5.0.0";
 
   src = fetchFromGitHub {
     owner = "stackrox";
     repo = "stackrox";
     rev = finalAttrs.version;
-    sha256 = "sha256-/POLN5mZ7Y4rBtmElHmlr9TOruGigH0aBo+eI5da6t8=";
+    sha256 = "sha256-rE0VSb0Lup1/rNtX9IGeMMUmIusq/09CtbYXRljZPHA=";
   };
 
-  vendorHash = "sha256-sP4Xkenq8gOMk2PnyA0kzls63r1uzlJDhVse6N+m3Uk=";
+  vendorHash = "sha256-FrWS34jFV8NFvcWga6o8wA3US+e6TQKxSio5pp7H21E=";
 
   nativeBuildInputs = [ installShellFiles ];
 
