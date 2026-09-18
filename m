From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetbrains.goland: 2026.2.2.1 -> 2026.2.3
Date: Fri, 18 Sep 2026 11:25:57 +0000
Message-ID: <564558.patch.785a15778fa9@nixpkgs.nixlore.dev>
In-Reply-To: <564558@nixpkgs.nixlore.dev>
References: <564558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564558/commits/785a15778fa97b422de85cd7f18681395af5283d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/jetbrains/ides/goland.nix            | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/ides/goland.nix b/pkgs/applications/editors/jetbrains/ides/goland.nix
index b8d42d9d54b1..932f99ad334d 100644
--- a/pkgs/applications/editors/jetbrains/ides/goland.nix
+++ b/pkgs/applications/editors/jetbrains/ides/goland.nix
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
