From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] boring: enable structuredAttrs
Date: Wed, 09 Dec 2026 17:38:27 +0000
Message-ID: <599946.patch.c99698552ca4@nixpkgs.nixlore.dev>
In-Reply-To: <599946@nixpkgs.nixlore.dev>
References: <599946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599946/commits/c99698552ca42001d2d895e68d0d309d20c950f6
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/boring/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/bo/boring/package.nix b/pkgs/by-name/bo/boring/package.nix
index 26b4fc9558ec..361e43fd7152 100644
--- a/pkgs/by-name/bo/boring/package.nix
+++ b/pkgs/by-name/bo/boring/package.nix
@@ -54,6 +54,8 @@ buildGoModule (finalAttrs: {
     updateScript = nix-update-script { };
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "SSH tunnel manager";
     homepage = "https://github.com/alebeck/boring";
