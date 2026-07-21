From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gotify-cli: 2.3.2 -> 2.4.0
Date: Tue, 21 Jul 2026 23:57:53 +0000
Message-ID: <544375.patch.58d6fde159bd@nixpkgs.nixlore.dev>
In-Reply-To: <544375@nixpkgs.nixlore.dev>
References: <544375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544375/commits/58d6fde159bd16b3b4f3faa84c723a729ee7269a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gotify-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gotify-cli/package.nix b/pkgs/by-name/go/gotify-cli/package.nix
index 23d968f98aba..ce38f358cee0 100644
--- a/pkgs/by-name/go/gotify-cli/package.nix
+++ b/pkgs/by-name/go/gotify-cli/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "gotify-cli";
-  version = "2.3.2";
+  version = "2.4.0";
 
   src = fetchFromGitHub {
     owner = "gotify";
     repo = "cli";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-GwPIGWEpj5GjGV9bz3LctZctHQe+Vywoc1piNb9vAAw=";
+    sha256 = "sha256-l6WiwAIxKSQnciyssY+dfEdn+GuCSrXdxxBNek4XRiA=";
   };
 
-  vendorHash = "sha256-+G0LWlPiDcYmEou4gpoIU/OAjzQ3VSHftM1ViG9lhYM=";
+  vendorHash = "sha256-320MFcSPv05Zh/Lawq6ry+eemcsRpJu85LSd6TOZ8mM=";
 
   postInstall = ''
     mv $out/bin/cli $out/bin/gotify
