From: "Rolf Verschuuren" <rvers@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] unison-ucm: added aarch64 platform
Date: Mon, 22 Sep 2025 16:20:43 +0000
Message-ID: <445262.patch.7e780355f639@nixpkgs.nixlore.dev>
In-Reply-To: <445262@nixpkgs.nixlore.dev>
References: <445262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445262/commits/7e780355f63982eb861aef276fac6e90fe8645af
X-GitHub-Login: LowYieldFire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unison-ucm/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/un/unison-ucm/package.nix b/pkgs/by-name/un/unison-ucm/package.nix
index 48f6bf8422b7..d7c653248e85 100644
--- a/pkgs/by-name/un/unison-ucm/package.nix
+++ b/pkgs/by-name/un/unison-ucm/package.nix
@@ -86,6 +86,7 @@ stdenv.mkDerivation (finalAttrs: {
       "x86_64-darwin"
       "x86_64-linux"
       "aarch64-darwin"
+      "aarch64-linux"
     ];
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
   };
