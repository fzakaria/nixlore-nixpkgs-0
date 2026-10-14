From: "glyph" <mail@apophenic.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 45/56] nixos/fluxer: do not open firewall by default
Date: Wed, 14 Oct 2026 17:11:13 +0000
Message-ID: <574069.patch.b945fe2c805a@nixpkgs.nixlore.dev>
In-Reply-To: <574069@nixpkgs.nixlore.dev>
References: <574069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574069/commits/b945fe2c805a5ae21713dd5c00b4f7d91f53d161
X-GitHub-Login: strangeglyph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/fluxer/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/fluxer/default.nix b/nixos/modules/services/web-apps/fluxer/default.nix
index 4c3fc57da724..6c9e09eea35f 100644
--- a/nixos/modules/services/web-apps/fluxer/default.nix
+++ b/nixos/modules/services/web-apps/fluxer/default.nix
@@ -242,8 +242,8 @@ in
         - the livekit TCP and UDP ports
       '';
       type = types.bool;
-      default = true;
-      example = false;
+      default = false;
+      example = true;
     };
     log_level = mkOption {
       description = ''
