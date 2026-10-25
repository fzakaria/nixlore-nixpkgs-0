From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bulwark-plugins.external-mail-warning: 1.3.1 -> 1.5.0
Date: Sun, 25 Oct 2026 09:48:32 +0000
Message-ID: <578722.patch.31478f229d31@nixpkgs.nixlore.dev>
In-Reply-To: <578722@nixpkgs.nixlore.dev>
References: <578722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578722/commits/31478f229d31f1eb82bbe9c064de76476584ff74
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/bulwark/plugins.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bu/bulwark/plugins.nix b/pkgs/by-name/bu/bulwark/plugins.nix
index a3c55ac1ded8..c1126d6dfec4 100644
--- a/pkgs/by-name/bu/bulwark/plugins.nix
+++ b/pkgs/by-name/bu/bulwark/plugins.nix
@@ -96,10 +96,10 @@ in
   });
   external-mail-warning = mkBulwarkPlugin (finalAttrs: {
     pname = "bulwark-plugin-external-mail-warning";
-    version = "1.3.1";
+    version = "1.5.0";
     src = fetchzip {
       url = "https://extensions.bulwarkmail.org/api/v1/bundle/external-mail-warning/${finalAttrs.version}";
-      hash = "sha256-J0+WCqc8GGw8txZ1g/4JhnivcLA5iuZOQdlXuUSJMxA=";
+      hash = "sha256-WLlJupQkGxRGzxRyEQ2nhcd6kDSutQqUMx/qTd9EcTw=";
       extension = "zip";
       stripRoot = false;
     };
