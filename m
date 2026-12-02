From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] [DO NOT MERGE] libgcrypt: mark for removal
Date: Wed, 02 Dec 2026 14:37:54 +0000
Message-ID: <596644.patch.9b41071604cf@nixpkgs.nixlore.dev>
In-Reply-To: <596644@nixpkgs.nixlore.dev>
References: <596644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596644/commits/9b41071604cf96b8325b703cecf1d27172669646
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libgcrypt/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/libgcrypt/package.nix b/pkgs/by-name/li/libgcrypt/package.nix
index 0b3c35895961..85ad46ea48c7 100644
--- a/pkgs/by-name/li/libgcrypt/package.nix
+++ b/pkgs/by-name/li/libgcrypt/package.nix
@@ -120,5 +120,6 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [ coolcuber ];
     identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "gnupg" finalAttrs.version;
+    problems.removalTreewide.message = "bye bye gpg";
   };
 })
