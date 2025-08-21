From: "Dmitriy Kholkin" <ataraxiadev@ataraxiadev.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ivpn: remove ataraxiasjel as maintainer
Date: Thu, 21 Aug 2025 17:00:41 +0000
Message-ID: <435616.patch.fbe6781b6795@nixpkgs.nixlore.dev>
In-Reply-To: <435616@nixpkgs.nixlore.dev>
References: <435616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435616/commits/fbe6781b6795c0c243d30d2abd232d1b8cf8b4ca
X-GitHub-Login: AtaraxiaSjel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/ivpn/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/tools/networking/ivpn/default.nix b/pkgs/tools/networking/ivpn/default.nix
index 80c977d3d970..c90c674d6dca 100644
--- a/pkgs/tools/networking/ivpn/default.nix
+++ b/pkgs/tools/networking/ivpn/default.nix
@@ -52,10 +52,7 @@ builtins.mapAttrs
           homepage = "https://www.ivpn.net/apps";
           changelog = "https://github.com/ivpn/desktop-app/releases/tag/v${version}";
           license = lib.licenses.gpl3Only;
-          maintainers = with lib.maintainers; [
-            urandom
-            ataraxiasjel
-          ];
+          maintainers = with lib.maintainers; [ urandom ];
           mainProgram = "ivpn";
         };
       }
