From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloudflared: 2026.6.1 -> 2026.7.1
Date: Sun, 12 Jul 2026 22:34:19 +0000
Message-ID: <541235.patch.fd0e52b38209@nixpkgs.nixlore.dev>
In-Reply-To: <541235@nixpkgs.nixlore.dev>
References: <541235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541235/commits/fd0e52b382090bc919347c6b17a4d2f7f94f17df
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/cloudflare/cloudflared/releases/tag/2026.7.1
Diff: https://github.com/cloudflare/cloudflared/compare/2026.6.1...2026.7.1
---
 pkgs/by-name/cl/cloudflared/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/cloudflared/package.nix b/pkgs/by-name/cl/cloudflared/package.nix
index 384532faa0c8..c994a986cb17 100644
--- a/pkgs/by-name/cl/cloudflared/package.nix
+++ b/pkgs/by-name/cl/cloudflared/package.nix
@@ -9,13 +9,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "cloudflared";
-  version = "2026.6.1";
+  version = "2026.7.1";
 
   src = fetchFromGitHub {
     owner = "cloudflare";
     repo = "cloudflared";
     tag = finalAttrs.version;
-    hash = "sha256-TQW0XnYS96sX/+dTGocKzz91fJG58cSV3jGZI3TBaeg=";
+    hash = "sha256-jCiJogz7jz/tz168qRst3MRWgtHLKTniO+N6aRuOmK4=";
   };
 
   vendorHash = null;
