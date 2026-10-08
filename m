From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] jq: add fixme(time32) comment
Date: Thu, 08 Oct 2026 18:10:09 +0000
Message-ID: <571813.patch.9c0c77a3e769@nixpkgs.nixlore.dev>
In-Reply-To: <571813@nixpkgs.nixlore.dev>
References: <571813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571813/commits/9c0c77a3e76909a6c52021df2845637a3d07e585
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jq/jq/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/jq/jq/package.nix b/pkgs/by-name/jq/jq/package.nix
index fdd171b08316..477079fbf954 100644
--- a/pkgs/by-name/jq/jq/package.nix
+++ b/pkgs/by-name/jq/jq/package.nix
@@ -35,6 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
     # See also: https://github.com/jqlang/jq/blob/859a8073ee8a21f2133154eea7c2bd5e0d60837f/tests/optional.test#L15-L18
     # "-D_TIME_BITS=64 -D_FILE_OFFSET_BITS=64" would be preferable, but breaks with dynamic linking,
     # unless done globally in stdenv for all of 32 bit.
+    # FIXME(time32)
     ./disable-end-of-epoch-conversion-test.patch
   ];
 
