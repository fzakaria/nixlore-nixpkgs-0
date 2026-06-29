From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nginx: add ma27 and leona to maintainers and remove inactive maintainers
Date: Mon, 29 Jun 2026 08:56:00 +0000
Message-ID: <536585.patch.28d04b39d266@nixpkgs.nixlore.dev>
In-Reply-To: <536585@nixpkgs.nixlore.dev>
References: <536585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536585/commits/28d04b39d2661b8c78ca2370263e540700a6abb7
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/nginx/generic.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/nginx/generic.nix b/pkgs/servers/http/nginx/generic.nix
index f65cd0044fbb..16531eac8cb5 100644
--- a/pkgs/servers/http/nginx/generic.nix
+++ b/pkgs/servers/http/nginx/generic.nix
@@ -314,9 +314,9 @@ stdenv.mkDerivation {
         broken = lib.any (m: m.meta.broken or false) modules;
         platforms = lib.platforms.all;
         maintainers = with lib.maintainers; [
-          das_j
-          fpletz
           helsinki-Jo
+          ma27
+          leona
         ];
       };
 }
