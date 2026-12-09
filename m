From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bulwark-plugins.jitsi-meet: 1.0.1 -> 1.4.0
Date: Wed, 09 Dec 2026 12:48:38 +0000
Message-ID: <599817.patch.500bd95349bf@nixpkgs.nixlore.dev>
In-Reply-To: <599817@nixpkgs.nixlore.dev>
References: <599817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599817/commits/500bd95349bf87b902591206fc7912dbdad00d10
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/bulwark/plugins.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bu/bulwark/plugins.nix b/pkgs/by-name/bu/bulwark/plugins.nix
index a3c55ac1ded8..f19749a6b797 100644
--- a/pkgs/by-name/bu/bulwark/plugins.nix
+++ b/pkgs/by-name/bu/bulwark/plugins.nix
@@ -144,10 +144,10 @@ in
   });
   jitsi-meet = mkBulwarkPlugin (finalAttrs: {
     pname = "bulwark-plugin-jitsi-meet";
-    version = "1.0.1";
+    version = "1.4.0";
     src = fetchzip {
       url = "https://extensions.bulwarkmail.org/api/v1/bundle/jitsi-meet/${finalAttrs.version}";
-      hash = "sha256-8HYA5Ihi3D9ia4RxxM/J3lfB1qxB3LDyVYx4TDTNSJo=";
+      hash = "sha256-TZylbho7BRY/tMqRWgE8IZsOo9aR8OgoT0V7GFg989o=";
       extension = "zip";
       stripRoot = false;
     };
