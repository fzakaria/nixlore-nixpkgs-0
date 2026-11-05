From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant.intents: fix license
Date: Thu, 05 Nov 2026 10:26:25 +0000
Message-ID: <583558.patch.6e4ef08c0b40@nixpkgs.nixlore.dev>
In-Reply-To: <583558@nixpkgs.nixlore.dev>
References: <583558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583558/commits/6e4ef08c0b40fa7886aadf11fd50c7f0e5aeca44
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/servers/home-assistant/intents.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/intents.nix b/pkgs/servers/home-assistant/intents.nix
index 7379fd62d43f..7f24205961c8 100644
--- a/pkgs/servers/home-assistant/intents.nix
+++ b/pkgs/servers/home-assistant/intents.nix
@@ -64,7 +64,7 @@ buildPythonPackage (finalAttrs: {
     description = "Intents to be used with Home Assistant";
     homepage = "https://github.com/OHF-Voice/intents-package";
     # https://github.com/OHF-Voice/intents-package/issues/12
-    license = lib.licenses.cc-by-40;
+    license = lib.licenses.asl20;
     teams = [ lib.teams.home-assistant ];
   };
 })
