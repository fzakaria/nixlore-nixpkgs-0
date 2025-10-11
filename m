From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/90] nixos/rss-bridge: `types.str` -> `types.path` for path options
Date: Sat, 11 Oct 2025 08:15:34 +0000
Message-ID: <450933.patch.52300a6da8df@nixpkgs.nixlore.dev>
In-Reply-To: <450933@nixpkgs.nixlore.dev>
References: <450933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450933/commits/52300a6da8df67f7fe31dde9bb2f088d0442f9f9
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/rss-bridge.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/rss-bridge.nix b/nixos/modules/services/web-apps/rss-bridge.nix
index d847f6005309..c8cef9b2f7b7 100644
--- a/nixos/modules/services/web-apps/rss-bridge.nix
+++ b/nixos/modules/services/web-apps/rss-bridge.nix
@@ -88,7 +88,7 @@ in
       };
 
       dataDir = mkOption {
-        type = types.str;
+        type = types.path;
         default = "/var/lib/rss-bridge";
         description = ''
           Location in which cache directory will be created.
