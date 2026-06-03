From: "Drew Smirnoff" <me@andrinoff.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix: use buildGoLatestModule for matcha
Date: Wed, 03 Jun 2026 13:09:18 +0000
Message-ID: <527552.patch.e3861183e96e@nixpkgs.nixlore.dev>
In-Reply-To: <527552@nixpkgs.nixlore.dev>
References: <527552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527552/commits/e3861183e96e92bcc96bbab5fbe6c94ef54b26eb
X-GitHub-Login: andrinoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/matcha/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/matcha/package.nix b/pkgs/by-name/ma/matcha/package.nix
index d53765f5df02..aebae96a5f20 100644
--- a/pkgs/by-name/ma/matcha/package.nix
+++ b/pkgs/by-name/ma/matcha/package.nix
@@ -10,7 +10,7 @@
   versionCheckHook,
 }:
 
-buildGoModule (finalAttrs: {
+buildLatestGoModule (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "matcha";
