From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] libqmi: add gi-docgen to buildInputs for host pkg-config lookup
Date: Wed, 06 May 2026 17:48:15 +0000
Message-ID: <517385.patch.ea77d3d909b5@nixpkgs.nixlore.dev>
In-Reply-To: <517385@nixpkgs.nixlore.dev>
References: <517385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517385/commits/ea77d3d909b5002d2911b72328b5fa0726b1fece
X-GitHub-Login: siraben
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
 
