From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Revert "home-assistant-custom-components.pi-hole-v6: 1.23.0 -> 1.24.0b5"
Date: Mon, 07 Dec 2026 23:25:57 +0000
Message-ID: <599000.patch.a684598ab5cc@nixpkgs.nixlore.dev>
In-Reply-To: <599000@nixpkgs.nixlore.dev>
References: <599000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599000/commits/a684598ab5ccf3eb1ba4bf3f1ed1810d943b7f40
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 343f26a308d5f99044284602e6a60b62a9dea03c.
---
 .../home-assistant/custom-components/pi-hole-v6/package.nix   | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/pi-hole-v6/package.nix b/pkgs/servers/home-assistant/custom-components/pi-hole-v6/package.nix
index bb9b627e6715..ea89abf92e5b 100644
--- a/pkgs/servers/home-assistant/custom-components/pi-hole-v6/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/pi-hole-v6/package.nix
@@ -8,13 +8,13 @@
 buildHomeAssistantComponent rec {
   owner = "bastgau";
   domain = "pi_hole_v6";
-  version = "1.24.0b5";
+  version = "1.23.0";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "ha-pi-hole-v6";
     tag = "v${version}";
-    hash = "sha256-XZG08r39x3a2TJVkFsUijIlSpjc6lgGP9IAIaXBijtA=";
+    hash = "sha256-MLykZvrggKPwApc/uZgfNmv004lRLPsFucjgHH/zFq4=";
   };
 
   # has no tests
