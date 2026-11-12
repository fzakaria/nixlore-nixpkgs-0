From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libretro.dosbox-pure: fix license
Date: Thu, 12 Nov 2026 11:10:57 +0000
Message-ID: <587134.patch.957dec3f6a54@nixpkgs.nixlore.dev>
In-Reply-To: <587134@nixpkgs.nixlore.dev>
References: <587134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587134/commits/957dec3f6a541ed68e2c3799521eb218ae006428
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The sources are licensed under "version 2 of the License, or (at
your option) any later version", as also stated in the README.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/li/libretroPackages/cores/dosbox-pure.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/dosbox-pure.nix b/pkgs/by-name/li/libretroPackages/cores/dosbox-pure.nix
index 4a823b8cff4f..ca4386b7e1dd 100644
--- a/pkgs/by-name/li/libretroPackages/cores/dosbox-pure.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/dosbox-pure.nix
@@ -20,6 +20,6 @@ mkLibretroCore {
   meta = {
     description = "Port of DOSBox to libretro aiming for simplicity and ease of use";
     homepage = "https://codeberg.org/schelling/dosbox-pure";
-    license = lib.licenses.gpl2Only;
+    license = lib.licenses.gpl2Plus;
   };
 }
