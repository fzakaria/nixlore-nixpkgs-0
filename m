From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xmlstarlet: add evanwporter as maintainer
Date: Thu, 17 Sep 2026 00:56:41 +0000
Message-ID: <564063.patch.9e8aa9341ef7@nixpkgs.nixlore.dev>
In-Reply-To: <564063@nixpkgs.nixlore.dev>
References: <564063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564063/commits/9e8aa9341ef7c825f884fecc265640be0d3d45b9
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xm/xmlstarlet/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/xm/xmlstarlet/package.nix b/pkgs/by-name/xm/xmlstarlet/package.nix
index d012cd304a88..6547acabd347 100644
--- a/pkgs/by-name/xm/xmlstarlet/package.nix
+++ b/pkgs/by-name/xm/xmlstarlet/package.nix
@@ -57,5 +57,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     mainProgram = "xmlstarlet";
     platforms = lib.platforms.unix;
+    maintainers = [ lib.maintainers.evanwporter ];
   };
 })
