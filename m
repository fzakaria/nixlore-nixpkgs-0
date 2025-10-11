From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/90] nixos/dolibarr: `types.str` -> `types.path` for path options
Date: Sat, 11 Oct 2025 08:15:31 +0000
Message-ID: <450933.patch.004cdff8ea43@nixpkgs.nixlore.dev>
In-Reply-To: <450933@nixpkgs.nixlore.dev>
References: <450933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450933/commits/004cdff8ea43c5ba7a991dacf3c5d89f69e6cab9
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/dolibarr.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/dolibarr.nix b/nixos/modules/services/web-apps/dolibarr.nix
index 1e22847063b2..41bfc4fb9301 100644
--- a/nixos/modules/services/web-apps/dolibarr.nix
+++ b/nixos/modules/services/web-apps/dolibarr.nix
@@ -120,7 +120,7 @@ in
     };
 
     stateDir = mkOption {
-      type = types.str;
+      type = types.path;
       default = "/var/lib/dolibarr";
       description = ''
         State and configuration directory dolibarr will use.
