From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.ntfy: 1.2.0-pre.4 -> 1.2.1
Date: Tue, 12 May 2026 15:38:13 +0000
Message-ID: <519462.patch.b2c003751e63@nixpkgs.nixlore.dev>
In-Reply-To: <519462@nixpkgs.nixlore.dev>
References: <519462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519462/commits/b2c003751e6341e188af01b9e7236a1cb2f1885d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../servers/home-assistant/custom-components/ntfy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/ntfy/package.nix b/pkgs/servers/home-assistant/custom-components/ntfy/package.nix
index e448ba8568f7..f14e612348f5 100644
--- a/pkgs/servers/home-assistant/custom-components/ntfy/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/ntfy/package.nix
@@ -8,13 +8,13 @@
 buildHomeAssistantComponent rec {
   owner = "hbrennhaeuser";
   domain = "ntfy";
-  version = "1.2.0-pre.4";
+  version = "1.2.1";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "homeassistant_integration_ntfy";
     rev = "v${version}";
-    hash = "sha256-iDQE/pyXMSvOt9+CgXUb+1XoMHUjPhIByspsKLU0Z50=";
+    hash = "sha256-2GPAOJKsxjTXfE1ZmV+d3p9qmEOKOPJElGvM0gY6tow=";
   };
 
   dependencies = [
