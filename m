From: "Jo Turk" <git@joturk.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] broadcast-box: add joturk as maintainer
Date: Sun, 15 Nov 2026 05:47:00 +0000
Message-ID: <588479.patch.ffd02d0e330a@nixpkgs.nixlore.dev>
In-Reply-To: <588479@nixpkgs.nixlore.dev>
References: <588479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588479/commits/ffd02d0e330af0efbfcfce01b8cf03cd2a4220e9
X-GitHub-Login: JoTurk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/broadcast-box/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/br/broadcast-box/package.nix b/pkgs/by-name/br/broadcast-box/package.nix
index a176bb35c510..41ce9ee5fb02 100644
--- a/pkgs/by-name/br/broadcast-box/package.nix
+++ b/pkgs/by-name/br/broadcast-box/package.nix
@@ -62,7 +62,10 @@ buildGoModule {
     description = "WebRTC broadcast server";
     homepage = "https://github.com/Glimesh/broadcast-box";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ JManch ];
+    maintainers = with lib.maintainers; [
+      JManch
+      joturk
+    ];
     platforms = lib.platforms.unix;
     mainProgram = "broadcast-box";
   };
