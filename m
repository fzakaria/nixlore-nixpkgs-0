From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cloudflared: add ryand56 as maintainer
Date: Mon, 16 Mar 2026 08:18:15 +0000
Message-ID: <500336.patch.c8f552920c09@nixpkgs.nixlore.dev>
In-Reply-To: <500336@nixpkgs.nixlore.dev>
References: <500336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500336/commits/c8f552920c09aeb4c4472f31b6213d62cb3bac52
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cloudflared/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/cl/cloudflared/package.nix b/pkgs/by-name/cl/cloudflared/package.nix
index 2ddbcfd9ab25..301cc0fd57b5 100644
--- a/pkgs/by-name/cl/cloudflared/package.nix
+++ b/pkgs/by-name/cl/cloudflared/package.nix
@@ -105,6 +105,7 @@ buildGoModule (finalAttrs: {
       piperswe
       qjoly
       wrbbz
+      ryand56
     ];
     mainProgram = "cloudflared";
   };
