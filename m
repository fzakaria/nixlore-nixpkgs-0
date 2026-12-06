From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.elegoo_printer: 2.15.0 -> 2.16.0
Date: Sun, 06 Dec 2026 21:17:13 +0000
Message-ID: <598462.patch.3695b7f26df2@nixpkgs.nixlore.dev>
In-Reply-To: <598462@nixpkgs.nixlore.dev>
References: <598462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598462/commits/3695b7f26df290aeab8b060cffd162f0ebb4670e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/elegoo_printer/package.nix              | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/elegoo_printer/package.nix b/pkgs/servers/home-assistant/custom-components/elegoo_printer/package.nix
index cac9fb756ac7..01b2aaca40e2 100644
--- a/pkgs/servers/home-assistant/custom-components/elegoo_printer/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/elegoo_printer/package.nix
@@ -20,13 +20,13 @@
 buildHomeAssistantComponent rec {
   owner = "danielcherubini";
   domain = "elegoo_printer";
-  version = "2.15.0";
+  version = "2.16.0";
 
   src = fetchFromGitHub {
     owner = "danielcherubini";
     repo = "elegoo-homeassistant";
     tag = "v${version}";
-    hash = "sha256-AA3unv5dLdkR1yJ6f7YsAfpsOQyQ0696RGAHi4wMdIY=";
+    hash = "sha256-zUZKWjUGoNkW371xVawdNKf1SmqnIGWX2q7eOMxpQVg=";
   };
 
   dependencies = [
