From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sway-audio-idle-inhibit: add yiyu as maintainer
Date: Sun, 11 Jan 2026 07:31:43 +0000
Message-ID: <478949.patch.4df4eb65bfde@nixpkgs.nixlore.dev>
In-Reply-To: <478949@nixpkgs.nixlore.dev>
References: <478949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478949/commits/4df4eb65bfde4ba1c22974bc73b734195ea66890
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/sway-audio-idle-inhibit/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sw/sway-audio-idle-inhibit/package.nix b/pkgs/by-name/sw/sway-audio-idle-inhibit/package.nix
index 1204a5c407e7..16b76d59d44f 100644
--- a/pkgs/by-name/sw/sway-audio-idle-inhibit/package.nix
+++ b/pkgs/by-name/sw/sway-audio-idle-inhibit/package.nix
@@ -48,7 +48,10 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/ErikReider/SwayAudioIdleInhibit";
     license = lib.licenses.gpl3Only;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ rafaelrc ];
+    maintainers = with lib.maintainers; [
+      rafaelrc
+      yiyu
+    ];
     mainProgram = "sway-audio-idle-inhibit";
   };
 })
