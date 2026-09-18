From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] octoprint.plugins.simpleemergencystop: fix license
Date: Fri, 18 Sep 2026 13:35:11 +0000
Message-ID: <564593.patch.2cdbba164dab@nixpkgs.nixlore.dev>
In-Reply-To: <564593@nixpkgs.nixlore.dev>
References: <564593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564593/commits/2cdbba164dab5b3c193e83fa6488b889c232feae
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/by-name/oc/octoprint/plugins.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/oc/octoprint/plugins.nix b/pkgs/by-name/oc/octoprint/plugins.nix
index bd52b6873645..17e749cc1761 100644
--- a/pkgs/by-name/oc/octoprint/plugins.nix
+++ b/pkgs/by-name/oc/octoprint/plugins.nix
@@ -500,7 +500,7 @@ in
     meta = {
       description = "Simple plugin that add an emergency stop button on NavBar of OctoPrint";
       homepage = "https://github.com/Sebclem/OctoPrint-SimpleEmergencyStop";
-      license = lib.licenses.agpl3Only;
+      license = lib.licenses.mit;
       maintainers = with lib.maintainers; [ WhittlesJr ];
     };
   };
