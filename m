From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gopls: 0.24.0 -> 0.24.0-pre.3
Date: Mon, 09 Nov 2026 17:36:38 +0000
Message-ID: <585599.patch.8cec6f33016f@nixpkgs.nixlore.dev>
In-Reply-To: <585599@nixpkgs.nixlore.dev>
References: <585599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585599/commits/8cec6f33016f83817bc295668a44c01675ae8eb1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gopls/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/go/gopls/package.nix b/pkgs/by-name/go/gopls/package.nix
index ed4e667d3416..af64fecc2e2a 100644
--- a/pkgs/by-name/go/gopls/package.nix
+++ b/pkgs/by-name/go/gopls/package.nix
@@ -11,7 +11,7 @@
 
 buildGoLatestModule (finalAttrs: {
   pname = "gopls";
-  version = "0.24.0";
+  version = "0.24.0-pre.3";
 
   src = fetchFromGitHub {
     owner = "golang";
