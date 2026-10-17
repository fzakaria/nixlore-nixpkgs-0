From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.battery_notes: 3.7.1 -> 3.7.2
Date: Sat, 17 Oct 2026 18:53:32 +0000
Message-ID: <575355.patch.9c216363957c@nixpkgs.nixlore.dev>
In-Reply-To: <575355@nixpkgs.nixlore.dev>
References: <575355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575355/commits/9c216363957c52b7291cfdc200424d8409efc39e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/battery_notes/package.nix               | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/battery_notes/package.nix b/pkgs/servers/home-assistant/custom-components/battery_notes/package.nix
index 5077f8db16e9..731d10578c13 100644
--- a/pkgs/servers/home-assistant/custom-components/battery_notes/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/battery_notes/package.nix
@@ -7,13 +7,13 @@
 buildHomeAssistantComponent rec {
   owner = "andrew-codechimp";
   domain = "battery_notes";
-  version = "3.7.1";
+  version = "3.7.2";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "HA-Battery-Notes";
     tag = version;
-    hash = "sha256-hLKxYoJK8C0eiONouRJLPpLxLWHm1w37NiCOSKyNyA0=";
+    hash = "sha256-Cf/MK9NBsU8TOdLz0c3jgzLdh88idQ0TxSFGrPG3NrA=";
   };
 
   # has no tests
