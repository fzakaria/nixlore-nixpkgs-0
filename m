From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bulwark-plugins.jitsi-meet: 1.0.1 -> 1.3.0
Date: Sun, 25 Oct 2026 09:51:51 +0000
Message-ID: <578724.patch.58fcafbe7755@nixpkgs.nixlore.dev>
In-Reply-To: <578724@nixpkgs.nixlore.dev>
References: <578724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578724/commits/58fcafbe775558f75db90d04fdd46eaace8e4c32
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/bulwark/plugins.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bu/bulwark/plugins.nix b/pkgs/by-name/bu/bulwark/plugins.nix
index a3c55ac1ded8..a5a2919467b4 100644
--- a/pkgs/by-name/bu/bulwark/plugins.nix
+++ b/pkgs/by-name/bu/bulwark/plugins.nix
@@ -144,10 +144,10 @@ in
   });
   jitsi-meet = mkBulwarkPlugin (finalAttrs: {
     pname = "bulwark-plugin-jitsi-meet";
-    version = "1.0.1";
+    version = "1.3.0";
     src = fetchzip {
       url = "https://extensions.bulwarkmail.org/api/v1/bundle/jitsi-meet/${finalAttrs.version}";
-      hash = "sha256-8HYA5Ihi3D9ia4RxxM/J3lfB1qxB3LDyVYx4TDTNSJo=";
+      hash = "sha256-gNdsf0g5z7u99UnUaEy0/YQgCsgFP9tyFh5OybyH1m0=";
       extension = "zip";
       stripRoot = false;
     };
