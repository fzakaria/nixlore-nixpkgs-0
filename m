From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] navidrome.plugins: fix sema-unused-def-lambda-witharg-formal
Date: Tue, 19 May 2026 13:12:16 +0000
Message-ID: <521940.patch.bc6cbd25ca7b@nixpkgs.nixlore.dev>
In-Reply-To: <521940@nixpkgs.nixlore.dev>
References: <521940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521940/commits/bc6cbd25ca7ba622395ecb46174cc874cd2bdb3a
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/navidrome/plugins/build-plugin.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/na/navidrome/plugins/build-plugin.nix b/pkgs/by-name/na/navidrome/plugins/build-plugin.nix
index ae91384401c5..4df3c436377e 100644
--- a/pkgs/by-name/na/navidrome/plugins/build-plugin.nix
+++ b/pkgs/by-name/na/navidrome/plugins/build-plugin.nix
@@ -10,7 +10,6 @@
   src,
   version,
   vendorHash,
-  meta,
   ...
 }@args:
 
