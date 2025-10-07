From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] imhex: add ryand56 to maintainers
Date: Tue, 07 Oct 2025 08:28:04 +0000
Message-ID: <449412.patch.c5a28a89cd77@nixpkgs.nixlore.dev>
In-Reply-To: <449412@nixpkgs.nixlore.dev>
References: <449412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449412/commits/c5a28a89cd7771dbde4d55edbc64536c907a05e1
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/imhex/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/im/imhex/package.nix b/pkgs/by-name/im/imhex/package.nix
index a6e6f1db7fdc..1ee656cdc5c5 100644
--- a/pkgs/by-name/im/imhex/package.nix
+++ b/pkgs/by-name/im/imhex/package.nix
@@ -142,6 +142,7 @@ stdenv.mkDerivation (finalAttrs: {
       kashw2
       cafkafk
       govanify
+      ryand56
     ];
     platforms = with lib.platforms; linux ++ darwin;
   };
