From: "solarfire" <xatra169@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] kate-discord-rpc: enable __structuredAttrs
Date: Wed, 29 Jul 2026 12:57:07 +0000
Message-ID: <547082.patch.527ecf9fd2f3@nixpkgs.nixlore.dev>
In-Reply-To: <547082@nixpkgs.nixlore.dev>
References: <547082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547082/commits/527ecf9fd2f38372009fa89d94013fc606e3a44c
X-GitHub-Login: Xatra1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kate-discord-rpc/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ka/kate-discord-rpc/package.nix b/pkgs/by-name/ka/kate-discord-rpc/package.nix
index b26a2427c171..27b2fd8c46d7 100644
--- a/pkgs/by-name/ka/kate-discord-rpc/package.nix
+++ b/pkgs/by-name/ka/kate-discord-rpc/package.nix
@@ -10,6 +10,7 @@
   ...
 }:
 stdenv.mkDerivation (finalAttrs: {
+  __structuredAttrs = true;
   pname = "kate-discord-rpc";
   version = "0-unstable-2026-03-17";
 
