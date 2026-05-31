From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libqmi: add gi-docgen to buildInputs for host pkg-config lookup
Date: Sun, 31 May 2026 00:42:41 +0000
Message-ID: <526181.patch.66075fce4ea4@nixpkgs.nixlore.dev>
In-Reply-To: <526181@nixpkgs.nixlore.dev>
References: <526181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526181/commits/66075fce4ea49212d951e4ff579f497627c9f2c5
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libqmi/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/libqmi/package.nix b/pkgs/by-name/li/libqmi/package.nix
index d0bd6bb1d99d..434dcf9e1ad6 100644
--- a/pkgs/by-name/li/libqmi/package.nix
+++ b/pkgs/by-name/li/libqmi/package.nix
@@ -71,6 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
     libmbim
   ]
   ++ lib.optionals withIntrospection [
+    gi-docgen
     libgudev
   ];
 
