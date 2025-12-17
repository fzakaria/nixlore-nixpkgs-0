From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.calendar_export: 0.1.0-unstable-2025-12-13 -> 0.2.0
Date: Wed, 17 Dec 2025 18:30:57 +0000
Message-ID: <471740.patch.cf847722d83a@nixpkgs.nixlore.dev>
In-Reply-To: <471740@nixpkgs.nixlore.dev>
References: <471740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471740/commits/cf847722d83a5a7e0d775d34e876356a0bdbbcf2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/calendar_export/package.nix               | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/custom-components/calendar_export/package.nix b/pkgs/servers/home-assistant/custom-components/calendar_export/package.nix
index 7e090b453eea..25a41fead6c9 100644
--- a/pkgs/servers/home-assistant/custom-components/calendar_export/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/calendar_export/package.nix
@@ -8,7 +8,7 @@
 buildHomeAssistantComponent {
   owner = "JosephAbbey";
   domain = "calendar_export";
-  version = "0.1.0-unstable-2025-12-13";
+  version = "0.2.0";
 
   src = fetchFromGitHub {
     owner = "JosephAbbey";
