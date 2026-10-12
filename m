From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iannix: fix license
Date: Mon, 12 Oct 2026 18:08:45 +0000
Message-ID: <573298.patch.f6ed8ca1f7cb@nixpkgs.nixlore.dev>
In-Reply-To: <573298@nixpkgs.nixlore.dev>
References: <573298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573298/commits/f6ed8ca1f7cbcd0fbd34d9838fb7f89987c0f2bf
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/by-name/ia/iannix/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ia/iannix/package.nix b/pkgs/by-name/ia/iannix/package.nix
index 60ec41f11e30..1388ed1a7288 100644
--- a/pkgs/by-name/ia/iannix/package.nix
+++ b/pkgs/by-name/ia/iannix/package.nix
@@ -41,7 +41,7 @@ stdenv.mkDerivation {
     description = "Graphical open-source sequencer";
     mainProgram = "iannix";
     homepage = "https://www.iannix.org/";
-    license = lib.licenses.lgpl3;
+    license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.linux;
     maintainers = [ ];
   };
