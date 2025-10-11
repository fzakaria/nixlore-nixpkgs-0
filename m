From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/90] nixos/gancio: `types.str` -> `types.path` for path options
Date: Sat, 11 Oct 2025 08:15:32 +0000
Message-ID: <450933.patch.035ff2c3c93b@nixpkgs.nixlore.dev>
In-Reply-To: <450933@nixpkgs.nixlore.dev>
References: <450933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450933/commits/035ff2c3c93bebd5019a90b163fb453343b20fb6
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/gancio.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/gancio.nix b/nixos/modules/services/web-apps/gancio.nix
index 6dc6c26bc089..5769bbf67e99 100644
--- a/nixos/modules/services/web-apps/gancio.nix
+++ b/nixos/modules/services/web-apps/gancio.nix
@@ -124,7 +124,7 @@ in
           log_path = mkOption {
             description = "Directory Gancio logs into";
             readOnly = true;
-            type = types.str;
+            type = types.path;
             default = "/var/log/gancio";
           };
         };
