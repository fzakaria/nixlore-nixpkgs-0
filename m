From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/23] prosody: add c3d2 team as maintainer
Date: Thu, 31 Jul 2025 22:22:50 +0000
Message-ID: <429967.patch.187ee9d89568@nixpkgs.nixlore.dev>
In-Reply-To: <429967@nixpkgs.nixlore.dev>
References: <429967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429967/commits/187ee9d89568fd82f24b35190264005682759b78
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/xmpp/prosody/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/xmpp/prosody/default.nix b/pkgs/servers/xmpp/prosody/default.nix
index 3628c23dc242..8f05fd61806f 100644
--- a/pkgs/servers/xmpp/prosody/default.nix
+++ b/pkgs/servers/xmpp/prosody/default.nix
@@ -123,5 +123,6 @@ stdenv.mkDerivation (finalAttrs: {
       toastal
       mirror230469
     ];
+    teams = with lib.teams; [ c3d2 ];
   };
 })
