From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/90] nixos/typesense: `types.str` -> `types.path` for path options
Date: Sat, 11 Oct 2025 08:15:28 +0000
Message-ID: <450933.patch.fbe912638894@nixpkgs.nixlore.dev>
In-Reply-To: <450933@nixpkgs.nixlore.dev>
References: <450933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450933/commits/fbe91263889469c09780188e3f0f4bf16681943e
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/search/typesense.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/search/typesense.nix b/nixos/modules/services/search/typesense.nix
index 8556bacd0a7a..55e5e4c216e7 100644
--- a/nixos/modules/services/search/typesense.nix
+++ b/nixos/modules/services/search/typesense.nix
@@ -46,7 +46,7 @@ in
         freeformType = settingsFormatIni.type;
         options.server = {
           data-dir = mkOption {
-            type = types.str;
+            type = types.path;
             default = "/var/lib/typesense";
             description = "Path to the directory where data will be stored on disk.";
           };
