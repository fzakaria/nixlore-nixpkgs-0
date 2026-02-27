From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixos/vikunja: swap service.frontendurl with service.publicurl
Date: Fri, 27 Feb 2026 16:51:11 +0000
Message-ID: <494871.patch.ba125630bf91@nixpkgs.nixlore.dev>
In-Reply-To: <494871@nixpkgs.nixlore.dev>
References: <494871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494871/commits/ba125630bf919aae2a18652b6cf097e8ebf4c006
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a6cf63d68d3a363207fcd7afbd82d12862c8335b)
---
 nixos/modules/services/web-apps/vikunja.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/vikunja.nix b/nixos/modules/services/web-apps/vikunja.nix
index c273cccff1e5..73d50c777bba 100644
--- a/nixos/modules/services/web-apps/vikunja.nix
+++ b/nixos/modules/services/web-apps/vikunja.nix
@@ -106,7 +106,7 @@ in
       };
       service = {
         interface = ":${toString cfg.port}";
-        frontendurl = "${cfg.frontendScheme}://${cfg.frontendHostname}/";
+        publicurl = "${cfg.frontendScheme}://${cfg.frontendHostname}/";
       };
       files = {
         basepath = "/var/lib/vikunja/files";
