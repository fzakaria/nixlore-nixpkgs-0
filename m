From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 74/90] nixos/lighthouse: `types.str` -> `types.path` for path options
Date: Sat, 11 Oct 2025 08:16:37 +0000
Message-ID: <450933.patch.bc217e337b78@nixpkgs.nixlore.dev>
In-Reply-To: <450933@nixpkgs.nixlore.dev>
References: <450933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450933/commits/bc217e337b78b3873e8a7cb7f95b94c8a8ad91ea
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/blockchain/ethereum/lighthouse.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/blockchain/ethereum/lighthouse.nix b/nixos/modules/services/blockchain/ethereum/lighthouse.nix
index 247174028adc..c094adf79a90 100644
--- a/nixos/modules/services/blockchain/ethereum/lighthouse.nix
+++ b/nixos/modules/services/blockchain/ethereum/lighthouse.nix
@@ -18,7 +18,7 @@ in
             enable = lib.mkEnableOption "Lightouse Beacon node";
 
             dataDir = lib.mkOption {
-              type = lib.types.str;
+              type = lib.types.path;
               default = "/var/lib/lighthouse-beacon";
               description = ''
                 Directory where data will be stored. Each chain will be stored under it's own specific subdirectory.
@@ -147,7 +147,7 @@ in
             };
 
             dataDir = lib.mkOption {
-              type = lib.types.str;
+              type = lib.types.path;
               default = "/var/lib/lighthouse-validator";
               description = ''
                 Directory where data will be stored. Each chain will be stored under it's own specific subdirectory.
