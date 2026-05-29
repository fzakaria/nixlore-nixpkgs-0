From: "Vonfry" <dev@vonfry.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/rsshub: fix config example to new variable name
Date: Fri, 29 May 2026 23:10:58 +0000
Message-ID: <525766.patch.47cc1eefa167@nixpkgs.nixlore.dev>
In-Reply-To: <525766@nixpkgs.nixlore.dev>
References: <525766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525766/commits/47cc1eefa1674a5ad5be9a029165cd1b44e5b3e6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ada5445f2cec9f86ec49251b46efa9fddfc850fb)
---
 nixos/modules/services/web-apps/rsshub.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/rsshub.nix b/nixos/modules/services/web-apps/rsshub.nix
index 912a6d36c1d3..f59948fb6085 100644
--- a/nixos/modules/services/web-apps/rsshub.nix
+++ b/nixos/modules/services/web-apps/rsshub.nix
@@ -49,7 +49,7 @@ in
         {
           REQUEST_TIMEOUT = "3000";
           REQUEST_RETRY = "10";
-          PUPPETEER_EXECUTABLE_PATH = lib.getExe pkgs.chromium";
+          CHROMIUM_EXECUTABLE_PATH = lib.getExe pkgs.chromium;
         }
       '';
       description = ''
