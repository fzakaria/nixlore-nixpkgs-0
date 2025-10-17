From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cdktf-cli: 0.21.0 -> 0.22.0-pre.0
Date: Fri, 17 Oct 2025 12:52:48 +0000
Message-ID: <452920.patch.913ffda01297@nixpkgs.nixlore.dev>
In-Reply-To: <452920@nixpkgs.nixlore.dev>
References: <452920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452920/commits/913ffda01297cb97c39efac350516b59a617210d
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
