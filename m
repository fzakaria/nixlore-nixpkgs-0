From: "Jonas Drotleff" <jonas.drotleff@3j14.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ltspice: fix source hash
Date: Thu, 08 Oct 2026 18:07:24 +0000
Message-ID: <571812.patch.fd2091b938c2@nixpkgs.nixlore.dev>
In-Reply-To: <571812@nixpkgs.nixlore.dev>
References: <571812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571812/commits/fd2091b938c2b1186501858d0989494178f94d86
X-GitHub-Login: 3j14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lt/ltspice/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/lt/ltspice/package.nix b/pkgs/by-name/lt/ltspice/package.nix
index f7d3efdf47bd..71de42732b57 100644
--- a/pkgs/by-name/lt/ltspice/package.nix
+++ b/pkgs/by-name/lt/ltspice/package.nix
@@ -14,7 +14,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   version = "26.1.1";
   src = fetchurl {
     url = "https://ltspice.analog.com/download/${finalAttrs.version}/LTspice64.msi";
-    hash = "sha256-JJ6948hOAfTOW1/3jGx1iPBJusha4WNfloz9vk9OzQM=";
+    hash = "sha256-IQxrgX5kcwhBGWlSzWj9HmkMlzwCou+EsE8k92qU9EY=";
   };
   dontUnpack = true;
   dontConfigure = true;
