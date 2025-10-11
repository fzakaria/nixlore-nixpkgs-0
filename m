From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cdktf-cli: 0.21.0 -> 0.22.0-pre.0
Date: Sat, 11 Oct 2025 11:58:28 +0000
Message-ID: <450975.patch.20d7fca4f0e1@nixpkgs.nixlore.dev>
In-Reply-To: <450975@nixpkgs.nixlore.dev>
References: <450975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450975/commits/20d7fca4f0e1020cea07c903febc6c8fef3df5ec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cd/cdktf-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cd/cdktf-cli/package.nix b/pkgs/by-name/cd/cdktf-cli/package.nix
index cb7372dc5d76..f7251640afde 100644
--- a/pkgs/by-name/cd/cdktf-cli/package.nix
+++ b/pkgs/by-name/cd/cdktf-cli/package.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cdktf-cli";
-  version = "0.21.0";
+  version = "0.22.0-pre.0";
 
   src = fetchFromGitHub {
     owner = "hashicorp";
     repo = "terraform-cdk";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iqy8j1bqwjSRBOj8kjFtAq9dLiv6dDbJsiFGQUhGW7k=";
+    hash = "sha256-zBWon3REgOEP7pnrZmuU7mPpfhU5vvq3zVF1tYzBeJI=";
   };
 
   offlineCache = fetchYarnDeps {
