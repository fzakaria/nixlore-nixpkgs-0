From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-ecoflow-exporter: 1.6.0 -> 2.0.0
Date: Wed, 18 Nov 2026 05:52:00 +0000
Message-ID: <589764.patch.38c637bbe746@nixpkgs.nixlore.dev>
In-Reply-To: <589764@nixpkgs.nixlore.dev>
References: <589764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589764/commits/38c637bbe74656a165729c7553dcc3ac7f3ad024
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-ecoflow-exporter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/go-ecoflow-exporter/package.nix b/pkgs/by-name/go/go-ecoflow-exporter/package.nix
index e31ba355034f..fcf0f0b7b318 100644
--- a/pkgs/by-name/go/go-ecoflow-exporter/package.nix
+++ b/pkgs/by-name/go/go-ecoflow-exporter/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "go-ecoflow-exporter";
-  version = "1.6.0";
+  version = "2.0.0";
 
   src = fetchFromGitHub {
     owner = "tess1o";
     repo = "go-ecoflow-exporter";
     tag = finalAttrs.version;
-    hash = "sha256-y273U4314oydC94sdFKiAEoZ7n4bYgiUxXf71p82qAc=";
+    hash = "sha256-E28FKSRGStZC2daHQ5snWNonH27W3J3n6JnVv0WfH/I=";
   };
 
-  vendorHash = "sha256-hsyEv+K8qL9KOrh5L6meeBOvE/WQ4F6hGBY5bWN0EFE=";
+  vendorHash = "sha256-A6mA0sJ5+QXEA6aRuVSwcfZVF3fYo1xXJgeHQcHzfVw=";
 
   ldflags = [
     "-s"
