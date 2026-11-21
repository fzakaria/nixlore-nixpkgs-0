From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.bambu_lab: 2.3.0 -> 2.4.1
Date: Sat, 21 Nov 2026 13:30:26 +0000
Message-ID: <591309.patch.2638611e56e0@nixpkgs.nixlore.dev>
In-Reply-To: <591309@nixpkgs.nixlore.dev>
References: <591309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591309/commits/2638611e56e0afd658a39aaf40a87fb79c1e8ff7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/bambu_lab/package.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/bambu_lab/package.nix b/pkgs/servers/home-assistant/custom-components/bambu_lab/package.nix
index 5cafbec6b439..1763c9bd8171 100644
--- a/pkgs/servers/home-assistant/custom-components/bambu_lab/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/bambu_lab/package.nix
@@ -14,13 +14,13 @@
 buildHomeAssistantComponent (finalAttrs: {
   owner = "greghesp";
   domain = "bambu_lab";
-  version = "2.3.0";
+  version = "2.4.1";
 
   src = fetchFromGitHub {
     inherit (finalAttrs) owner;
     repo = "ha-bambulab";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FqN+CKS17fv3f3AoqUxEGhjLXvTIWRcDPmrOHWLEpiI=";
+    hash = "sha256-yMWlv7sjhi5r7ZRKRF4z71VBDVWridMKDrwlW3U5oC4=";
   };
 
   dependencies = [ beautifulsoup4 ];
