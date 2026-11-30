From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] files-cli: 2.15.463 -> 2.15.650
Date: Mon, 30 Nov 2026 14:34:03 +0000
Message-ID: <595589.patch.038d607ca07d@nixpkgs.nixlore.dev>
In-Reply-To: <595589@nixpkgs.nixlore.dev>
References: <595589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595589/commits/038d607ca07d6df7fe7d8ac163215f10506ee24b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/files-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fi/files-cli/package.nix b/pkgs/by-name/fi/files-cli/package.nix
index ef8ba42d2e46..10bb498d199e 100644
--- a/pkgs/by-name/fi/files-cli/package.nix
+++ b/pkgs/by-name/fi/files-cli/package.nix
@@ -7,7 +7,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "files-cli";
-  version = "2.15.463";
+  version = "2.15.650";
 
   __structuredAttrs = true;
 
@@ -15,10 +15,10 @@ buildGoModule (finalAttrs: {
     repo = "files-cli";
     owner = "files-com";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OG/fMitBklIGAOV5+ghURpWw7NdiQR3eL6tL4fJOo7s=";
+    hash = "sha256-l+9R5QmanlzXPZBEMoYAZ8VO9/384M5AR95e6RV9LNs=";
   };
 
-  vendorHash = "sha256-p9MQvNZXkvcgKpIGqSNP+hCN2iMLsXplGp3236ZP2O0=";
+  vendorHash = "sha256-O5FyOv1YLANKsljbCbuxbVy7bkBPX2T+o88DaUD8kgE=";
 
   ldflags = [
     "-s"
