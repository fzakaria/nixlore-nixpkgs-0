From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] museum: 1.3.70 -> 1.3.71
Date: Mon, 07 Dec 2026 12:21:45 +0000
Message-ID: <598737.patch.ec94629f7039@nixpkgs.nixlore.dev>
In-Reply-To: <598737@nixpkgs.nixlore.dev>
References: <598737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598737/commits/ec94629f703935294e6d6b8346785d70bf25e031
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/museum/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mu/museum/package.nix b/pkgs/by-name/mu/museum/package.nix
index 90043b48860d..e23c1197cb0a 100644
--- a/pkgs/by-name/mu/museum/package.nix
+++ b/pkgs/by-name/mu/museum/package.nix
@@ -10,17 +10,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "museum";
-  version = "1.3.70";
+  version = "1.3.71";
 
   src = fetchFromGitHub {
     owner = "ente";
     repo = "ente";
     sparseCheckout = [ "server" ];
     tag = "photos-v${finalAttrs.version}";
-    hash = "sha256-fkGhC5htmeUIPADQWT1XFxBu3gciz1yVRQ4cEnu6kOw=";
+    hash = "sha256-TmETapp6fg+ZGz87+K+uGEoQsF54FIULH1B8nEc3Qug=";
   };
 
-  vendorHash = "sha256-H72pqaLsW2AgljnqGV3VBazDhLcheFqn84ilduaejh0=";
+  vendorHash = "sha256-FxQ+3q5YKObY1ttz1hsKTZD9Lm3VU1YZHlrvyLQV5C4=";
 
   sourceRoot = "${finalAttrs.src.name}/server";
 
