From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goland: 2026.2.2.1 -> 2026.2.3
Date: Tue, 06 Oct 2026 03:57:20 +0000
Message-ID: <570742.patch.89d7eefd1e02@nixpkgs.nixlore.dev>
In-Reply-To: <570742@nixpkgs.nixlore.dev>
References: <570742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570742/commits/89d7eefd1e02984f997537304b1a765c6bf1b2a2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goland/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/go/goland/package.nix b/pkgs/by-name/go/goland/package.nix
index b8d42d9d54b1..932f99ad334d 100644
--- a/pkgs/by-name/go/goland/package.nix
+++ b/pkgs/by-name/go/goland/package.nix
@@ -14,16 +14,16 @@ let
   # update-script-start: urls
   urls = {
     x86_64-linux = {
-      url = "https://download.jetbrains.com/go/goland-2026.2.2.1.tar.gz";
-      hash = "sha256-ENJ699YXT798jpTQQVpFwTvlhvXbQlwQMQxE3zXxVHE=";
+      url = "https://download.jetbrains.com/go/goland-2026.2.3.tar.gz";
+      hash = "sha256-CvPoLmP5BoJMScQf2/bG5nmgKrlKsR/ATycFCmlw128=";
     };
     aarch64-linux = {
-      url = "https://download.jetbrains.com/go/goland-2026.2.2.1-aarch64.tar.gz";
-      hash = "sha256-JxQLaXRb5nOKWQ/ZrpBoDotiauahIZy+VuuqZnxYfy0=";
+      url = "https://download.jetbrains.com/go/goland-2026.2.3-aarch64.tar.gz";
+      hash = "sha256-bUrRNCzhwqc4/ZP2oZ8qcSRcBP0pWhYqSGMF/D8T4qU=";
     };
     aarch64-darwin = {
-      url = "https://download.jetbrains.com/go/goland-2026.2.2.1-aarch64.dmg";
-      hash = "sha256-xTTNC4J1rRHtR+wZkZsDQX1x+BdYbhHb6ehOh/ToCMY=";
+      url = "https://download.jetbrains.com/go/goland-2026.2.3-aarch64.dmg";
+      hash = "sha256-ke7RSi4TH3q/4zGHo9vZlogNWJJxiVzisEZ0vvqV0nY=";
     };
   };
   # update-script-end: urls
@@ -37,8 +37,8 @@ in
   product = "Goland";
 
   # update-script-start: version
-  version = "2026.2.2.1";
-  buildNumber = "262.10315.160";
+  version = "2026.2.3";
+  buildNumber = "262.10968.67";
   # update-script-end: version
 
   src = fetchurl (urls.${system} or (throw "Unsupported system: ${system}"));
