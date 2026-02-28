From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] home-assistant-custom-components.scheduler: fix license
Date: Sat, 28 Feb 2026 23:44:41 +0000
Message-ID: <495356.patch.a0d7eac36922@nixpkgs.nixlore.dev>
In-Reply-To: <495356@nixpkgs.nixlore.dev>
References: <495356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495356/commits/a0d7eac36922d491b091fbf74bccde01b2a234ea
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/scheduler/package.nix      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/custom-components/scheduler/package.nix b/pkgs/servers/home-assistant/custom-components/scheduler/package.nix
index 46241485bd5d..4994b5586f8e 100644
--- a/pkgs/servers/home-assistant/custom-components/scheduler/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/scheduler/package.nix
@@ -26,6 +26,6 @@ buildHomeAssistantComponent rec {
     homepage = "https://github.com/nielsfaber/scheduler-component";
     changelog = "https://github.com/nielsfaber/scheduler-component/releases/tag/v${version}";
     maintainers = with maintainers; [ SuperSandro2000 ];
-    license = licenses.gpl3;
+    license = licenses.gpl3Plus;
   };
 }
