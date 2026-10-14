From: "glyph" <mail@apophenic.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/56] fluxer-gateway: fix main program
Date: Wed, 14 Oct 2026 17:10:45 +0000
Message-ID: <574069.patch.02675bec8818@nixpkgs.nixlore.dev>
In-Reply-To: <574069@nixpkgs.nixlore.dev>
References: <574069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574069/commits/02675bec8818d2a39955f7e0fd3faf90f3e3c2a2
X-GitHub-Login: strangeglyph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/fluxer/gateway.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/web-apps/fluxer/gateway.nix b/pkgs/servers/web-apps/fluxer/gateway.nix
index 710a24e19e3d..2289903cdd3c 100644
--- a/pkgs/servers/web-apps/fluxer/gateway.nix
+++ b/pkgs/servers/web-apps/fluxer/gateway.nix
@@ -127,6 +127,6 @@ beamPackages.rebar3Relx {
     # The following env vars are required for the program to start with a non-arcane error:
     # - RELX_OUT_FILE_PATH, some writeable directory
     # - FLUXER_ERLANG_NODE_NAME, name@fqdn or name@ip
-    mainProgram = "fluxer-gateway";
+    mainProgram = "fluxer_gateway";
   };
 }
