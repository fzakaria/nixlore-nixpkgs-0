From: =?utf-8?q?=E1=BC=84=CF=80=CE=B5=CE=B9=CF=81=CE=BF=CE=BD?= <ainfanteh@unal.edu.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] deluge: add a-peirogon as a maintainer
Date: Mon, 09 Mar 2026 02:51:35 +0000
Message-ID: <498104.patch.00c14c8a3c95@nixpkgs.nixlore.dev>
In-Reply-To: <498104@nixpkgs.nixlore.dev>
References: <498104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498104/commits/00c14c8a3c95b27dab1a4047e520399057698d13
X-GitHub-Login: an1nf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/p2p/deluge/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/p2p/deluge/default.nix b/pkgs/applications/networking/p2p/deluge/default.nix
index 230a00485e44..ef4bd7b5faef 100644
--- a/pkgs/applications/networking/p2p/deluge/default.nix
+++ b/pkgs/applications/networking/p2p/deluge/default.nix
@@ -106,6 +106,7 @@ let
         description = "Torrent client";
         homepage = "https://deluge-torrent.org";
         license = lib.licenses.gpl3Plus;
+        maintainers = with lib.maintainers; [ a-peirogon ];
         platforms = lib.platforms.all;
       };
     };
