From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.hass-opensprinkler: 1.5.1 -> 1.5.2
Date: Thu, 09 Oct 2025 14:25:00 +0000
Message-ID: <450317.patch.09108eafcaf6@nixpkgs.nixlore.dev>
In-Reply-To: <450317@nixpkgs.nixlore.dev>
References: <450317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450317/commits/09108eafcaf6e0d16078f3240c4ec9df14be133d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/hass-opensprinkler/package.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/hass-opensprinkler/package.nix b/pkgs/servers/home-assistant/custom-components/hass-opensprinkler/package.nix
index de84fb136b7c..6ccad4dbafc2 100644
--- a/pkgs/servers/home-assistant/custom-components/hass-opensprinkler/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/hass-opensprinkler/package.nix
@@ -8,13 +8,13 @@
 buildHomeAssistantComponent rec {
   owner = "vinteo";
   domain = "opensprinkler";
-  version = "1.5.1";
+  version = "1.5.2";
 
   src = fetchFromGitHub {
     owner = "vinteo";
     repo = "hass-opensprinkler";
     tag = "v${version}";
-    hash = "sha256-cq9BCN/lvEZ5xPt4cLOFwNP36S+u0hQr4o2gGFz0IGo=";
+    hash = "sha256-1wlknCsoLmin1b5uq0POjCZnzZB4styNPiaQWENZckc=";
   };
 
   dependencies = [
