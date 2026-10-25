From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doppler: 3.77.0 -> 3.77.1
Date: Sun, 25 Oct 2026 07:14:26 +0000
Message-ID: <578649.patch.a662a6c06921@nixpkgs.nixlore.dev>
In-Reply-To: <578649@nixpkgs.nixlore.dev>
References: <578649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578649/commits/a662a6c0692116796676a22f69ddc874bebaa867
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/doppler/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/do/doppler/package.nix b/pkgs/by-name/do/doppler/package.nix
index 6f14b8c511b7..f58562cc4107 100644
--- a/pkgs/by-name/do/doppler/package.nix
+++ b/pkgs/by-name/do/doppler/package.nix
@@ -10,13 +10,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "doppler";
-  version = "3.77.0";
+  version = "3.77.1";
 
   src = fetchFromGitHub {
     owner = "dopplerhq";
     repo = "cli";
     rev = finalAttrs.version;
-    hash = "sha256-TMkLfLb6A7N9eTP/uvU9Jqm/mF5Vc0C6MyAOw3SXZpM=";
+    hash = "sha256-mKcxWYaoQ3MjqMKSFlQ7S0//55XeXQTBjMQy6HYO1NM=";
   };
 
   vendorHash = "sha256-rDpr4qWhMWXEhgZrmoW5tzPZif3KAv3gDtJNtXzbVq0=";
