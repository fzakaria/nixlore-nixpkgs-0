From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] n8n-task-runner-launcher: 1.5.1 -> 1.6.1
Date: Tue, 10 Nov 2026 22:33:18 +0000
Message-ID: <586440.patch.2bb547b92320@nixpkgs.nixlore.dev>
In-Reply-To: <586440@nixpkgs.nixlore.dev>
References: <586440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586440/commits/2bb547b923202b1a15701be079b6940d599672bc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/n8/n8n-task-runner-launcher/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/n8/n8n-task-runner-launcher/package.nix b/pkgs/by-name/n8/n8n-task-runner-launcher/package.nix
index 79a00ac7e908..fe7b9f1b654c 100644
--- a/pkgs/by-name/n8/n8n-task-runner-launcher/package.nix
+++ b/pkgs/by-name/n8/n8n-task-runner-launcher/package.nix
@@ -6,16 +6,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "n8n-task-runner-launcher";
-  version = "1.5.1";
+  version = "1.6.1";
 
   src = fetchFromGitHub {
     owner = "n8n-io";
     repo = "task-runner-launcher";
     tag = finalAttrs.version;
-    hash = "sha256-7miyoNKsFKcVGvjy4p91NgXVe6WDgNu9KJcFwP2C7H0=";
+    hash = "sha256-Niyd5MWtAM9m4gYS6u7LQr1TyAsVwMjJ+l2LI3LMUuQ=";
   };
 
-  vendorHash = "sha256-bape7CPvVImmNdj5jso/BfHs17TDIfENTmCvMAT70Es=";
+  vendorHash = "sha256-MBZgivUnFtWvpA+xgW8LdfzT2qPLj8ROljJ3hgPCwOk=";
 
   postInstall = ''
     mv $out/bin/launcher $out/bin/n8n-task-runner-launcher
