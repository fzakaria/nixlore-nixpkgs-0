From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/vikunja: swap service.frontendurl with service.publicurl
Date: Mon, 02 Feb 2026 14:31:06 +0000
Message-ID: <486294.patch.a6cf63d68d3a@nixpkgs.nixlore.dev>
In-Reply-To: <486294@nixpkgs.nixlore.dev>
References: <486294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486294/commits/a6cf63d68d3a363207fcd7afbd82d12862c8335b
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/vikunja.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/vikunja.nix b/nixos/modules/services/web-apps/vikunja.nix
index f4fd912aed2a..f4935990d2fe 100644
--- a/nixos/modules/services/web-apps/vikunja.nix
+++ b/nixos/modules/services/web-apps/vikunja.nix
@@ -111,7 +111,7 @@ in
       };
       service = {
         interface = "${cfg.address}:${toString cfg.port}";
-        frontendurl = "${cfg.frontendScheme}://${cfg.frontendHostname}/";
+        publicurl = "${cfg.frontendScheme}://${cfg.frontendHostname}/";
       };
       files = {
         basepath = "/var/lib/vikunja/files";
