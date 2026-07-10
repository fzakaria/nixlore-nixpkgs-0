From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gopls: 0.23.0 -> 0.23.0-pre.2
Date: Fri, 10 Jul 2026 16:24:20 +0000
Message-ID: <540423.patch.4fa3ad57d740@nixpkgs.nixlore.dev>
In-Reply-To: <540423@nixpkgs.nixlore.dev>
References: <540423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540423/commits/4fa3ad57d740b29d119ccaeab0c4dc76601cae4d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gopls/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/go/gopls/package.nix b/pkgs/by-name/go/gopls/package.nix
index 1ce0b995c011..d3247ba9a962 100644
--- a/pkgs/by-name/go/gopls/package.nix
+++ b/pkgs/by-name/go/gopls/package.nix
@@ -11,7 +11,7 @@
 
 buildGoLatestModule (finalAttrs: {
   pname = "gopls";
-  version = "0.23.0";
+  version = "0.23.0-pre.2";
 
   src = fetchFromGitHub {
     owner = "golang";
