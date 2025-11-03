From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] shibboleth-sp: add maintainer iedame
Date: Mon, 03 Nov 2025 14:04:21 +0000
Message-ID: <458110.patch.3f8824f1297d@nixpkgs.nixlore.dev>
In-Reply-To: <458110@nixpkgs.nixlore.dev>
References: <458110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458110/commits/3f8824f1297d34a66b5b4bf44c0d28d6eec38db7
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shibboleth-sp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sh/shibboleth-sp/package.nix b/pkgs/by-name/sh/shibboleth-sp/package.nix
index a7a9f78caf07..6b0795452dfe 100644
--- a/pkgs/by-name/sh/shibboleth-sp/package.nix
+++ b/pkgs/by-name/sh/shibboleth-sp/package.nix
@@ -59,6 +59,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Enables SSO and Federation web applications written with any programming language or framework";
     platforms = lib.platforms.unix;
     license = lib.licenses.asl20;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ iedame ];
   };
 })
