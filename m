From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] n8n-task-runner-launcher: 1.5.0 -> 1.5.1
Date: Tue, 06 Oct 2026 17:28:03 +0000
Message-ID: <570951.patch.47fbcd4a5e0e@nixpkgs.nixlore.dev>
In-Reply-To: <570951@nixpkgs.nixlore.dev>
References: <570951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570951/commits/47fbcd4a5e0edb332a7beab64ddbb45332e59f38
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/n8/n8n-task-runner-launcher/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/n8/n8n-task-runner-launcher/package.nix b/pkgs/by-name/n8/n8n-task-runner-launcher/package.nix
index d2007c826601..79a00ac7e908 100644
--- a/pkgs/by-name/n8/n8n-task-runner-launcher/package.nix
+++ b/pkgs/by-name/n8/n8n-task-runner-launcher/package.nix
@@ -6,13 +6,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "n8n-task-runner-launcher";
-  version = "1.5.0";
+  version = "1.5.1";
 
   src = fetchFromGitHub {
     owner = "n8n-io";
     repo = "task-runner-launcher";
     tag = finalAttrs.version;
-    hash = "sha256-mAttwzQFzfth4UlxcpCbQsPw/ruOZXZuuW+JzVtzNlc=";
+    hash = "sha256-7miyoNKsFKcVGvjy4p91NgXVe6WDgNu9KJcFwP2C7H0=";
   };
 
   vendorHash = "sha256-bape7CPvVImmNdj5jso/BfHs17TDIfENTmCvMAT70Es=";
