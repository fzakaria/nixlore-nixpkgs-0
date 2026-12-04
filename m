From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.light-entity-card: 6.4.1 -> 7.0.0
Date: Fri, 04 Dec 2026 02:38:26 +0000
Message-ID: <597302.patch.6209cfa3a900@nixpkgs.nixlore.dev>
In-Reply-To: <597302@nixpkgs.nixlore.dev>
References: <597302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597302/commits/6209cfa3a900e2961517593c70938bb217693df1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-lovelace-modules/light-entity-card/package.nix   | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/light-entity-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/light-entity-card/package.nix
index 6c795141822c..531ecf50bfa0 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/light-entity-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/light-entity-card/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "light-entity-card";
-  version = "6.4.1";
+  version = "7.0.0";
 
   src = fetchFromGitHub {
     owner = "ljmerza";
     repo = "light-entity-card";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7nRONIGy7kOYJBx813f7luwMI1rDu9FR75OP5HBsDxY=";
+    hash = "sha256-pyQLSxsOGBLvfwTksWuGimGzjFz4Kl+3HnIIseYO5Hs=";
   };
 
-  npmDepsHash = "sha256-askNG1clZXaJbRBJH7HG/JGhxejmBq38py+A6sSmM3w=";
+  npmDepsHash = "sha256-pOlNe8coQcIN4rimglLj0tqDNzNyVbsGW2+oUMtql5I=";
 
   installPhase = ''
     runHook preInstall
