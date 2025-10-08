From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.fellow: 0-unstable-2025-08-06 -> 0-unstable-2025-10-06
Date: Wed, 08 Oct 2025 16:48:58 +0000
Message-ID: <449991.patch.cf851144a629@nixpkgs.nixlore.dev>
In-Reply-To: <449991@nixpkgs.nixlore.dev>
References: <449991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449991/commits/cf851144a629941d69136ace53f425a1e5f776c3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/fellow/package.nix     | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/fellow/package.nix b/pkgs/servers/home-assistant/custom-components/fellow/package.nix
index 4d5c99ccbee9..ba184bd05e9c 100644
--- a/pkgs/servers/home-assistant/custom-components/fellow/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/fellow/package.nix
@@ -10,13 +10,13 @@
 buildHomeAssistantComponent {
   owner = "NewsGuyTor";
   domain = "fellow";
-  version = "0-unstable-2025-08-06";
+  version = "0-unstable-2025-10-06";
 
   src = fetchFromGitHub {
     owner = "NewsGuyTor";
     repo = "FellowAiden-HomeAssistant";
-    rev = "bb0f3042e974a149a3597d06312e6be9b8d265ff";
-    hash = "sha256-cplIiFt0CkeOXjypvG0MR/t7PWzeaa2G6uScWSLbEpo=";
+    rev = "c0b724e2ac3174b99fcb7d05a9c63a3ac6ce03b4";
+    hash = "sha256-gK9lVFehqRWq7HQd+VPJB/iaIvLdHu51XxyfM14aY0s=";
   };
 
   passthru.updateScript = unstableGitUpdater { };
