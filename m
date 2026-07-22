From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vega-cli: 6.2.0 -> 6.3.0
Date: Wed, 22 Jul 2026 09:37:03 +0000
Message-ID: <544488.patch.2c954ce732c9@nixpkgs.nixlore.dev>
In-Reply-To: <544488@nixpkgs.nixlore.dev>
References: <544488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544488/commits/2c954ce732c93742c89e3d1637667a19172c7534
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vega-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ve/vega-cli/package.nix b/pkgs/by-name/ve/vega-cli/package.nix
index 00b952f147b1..c39495e18f85 100644
--- a/pkgs/by-name/ve/vega-cli/package.nix
+++ b/pkgs/by-name/ve/vega-cli/package.nix
@@ -11,13 +11,13 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "vega-cli";
-  version = "6.2.0";
+  version = "6.3.0";
 
   src = fetchFromGitHub {
     owner = "vega";
     repo = "vega";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YO3YzTRNJKDOgCxMXnw2P2d1ZN79Db3//L9iLjDGiyM=";
+    hash = "sha256-0b040dKo3QZQhR5blZpHVKE5E060f5sdm/qgBZrV1JU=";
   };
 
   postPatch = ''
@@ -31,7 +31,7 @@ buildNpmPackage (finalAttrs: {
     mv lerna.json.tmp lerna.json
   '';
 
-  npmDepsHash = "sha256-mBe1fHnhor7ZR8CuRNs1zD7JzaZXZI5VM7mdAieVKqE=";
+  npmDepsHash = "sha256-VZweWyBxZ702FNr5KV5lkukp8MctTfSbPzJEaEEqgi8=";
 
   npmWorkspace = "vega-cli";
 
