From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bulwark-plugins.jitsi-meet: 1.0.1 -> 1.3.1
Date: Wed, 18 Nov 2026 07:23:03 +0000
Message-ID: <589788.patch.0773d9adeb2f@nixpkgs.nixlore.dev>
In-Reply-To: <589788@nixpkgs.nixlore.dev>
References: <589788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589788/commits/0773d9adeb2fb42bfb8af9708d80ef7d3e17c626
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/bulwark/plugins.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bu/bulwark/plugins.nix b/pkgs/by-name/bu/bulwark/plugins.nix
index a3c55ac1ded8..341f4b92bc59 100644
--- a/pkgs/by-name/bu/bulwark/plugins.nix
+++ b/pkgs/by-name/bu/bulwark/plugins.nix
@@ -144,10 +144,10 @@ in
   });
   jitsi-meet = mkBulwarkPlugin (finalAttrs: {
     pname = "bulwark-plugin-jitsi-meet";
-    version = "1.0.1";
+    version = "1.3.1";
     src = fetchzip {
       url = "https://extensions.bulwarkmail.org/api/v1/bundle/jitsi-meet/${finalAttrs.version}";
-      hash = "sha256-8HYA5Ihi3D9ia4RxxM/J3lfB1qxB3LDyVYx4TDTNSJo=";
+      hash = "sha256-TxvQVV+ZmJxV/0FNShaXWhrvSxjNSvB3tNbhrEzhC88=";
       extension = "zip";
       stripRoot = false;
     };
