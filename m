From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] meek: enable structuredAttrs
Date: Sun, 29 Nov 2026 23:07:49 +0000
Message-ID: <595275.patch.e7aa184a8b17@nixpkgs.nixlore.dev>
In-Reply-To: <595275@nixpkgs.nixlore.dev>
References: <595275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595275/commits/e7aa184a8b17d7cf0555d7c922eb38c8f377aa6b
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/meek/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/me/meek/package.nix b/pkgs/by-name/me/meek/package.nix
index 8c6f80215947..cef92a0b1319 100644
--- a/pkgs/by-name/me/meek/package.nix
+++ b/pkgs/by-name/me/meek/package.nix
@@ -32,6 +32,8 @@ buildGoModule (finalAttrs: {
     installManPage doc/meek-server.1
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Blocking-resistant pluggable transport for Tor";
     longDescription = ''
