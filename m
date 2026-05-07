From: "Vonfry" <dev@vonfry.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/rsshub: fix config example to new variable name
Date: Thu, 07 May 2026 12:02:33 +0000
Message-ID: <517651.patch.ada5445f2cec@nixpkgs.nixlore.dev>
In-Reply-To: <517651@nixpkgs.nixlore.dev>
References: <517651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517651/commits/ada5445f2cec9f86ec49251b46efa9fddfc850fb
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
