From: "William Brockhus" <pickeringw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/18] octoprint.plugins.mqtt: 0.8.16 -> 0.8.17
Date: Tue, 15 Sep 2026 07:05:15 +0000
Message-ID: <563470.patch.3a57c8088478@nixpkgs.nixlore.dev>
In-Reply-To: <563470@nixpkgs.nixlore.dev>
References: <563470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563470/commits/3a57c8088478ebc55321aaec05ef17aa5c6ca95f
X-GitHub-Login: YodaDaCoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/OctoPrint/OctoPrint-MQTT/compare/0.8.16...0.8.17

Assisted-by: Claude Code (claude-sonnet-5)
---
 pkgs/by-name/oc/octoprint/plugins.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/oc/octoprint/plugins.nix b/pkgs/by-name/oc/octoprint/plugins.nix
index a2cd43e62cfb..a338d94c6793 100644
--- a/pkgs/by-name/oc/octoprint/plugins.nix
+++ b/pkgs/by-name/oc/octoprint/plugins.nix
@@ -274,14 +274,14 @@ in
 
   mqtt = buildPlugin rec {
     pname = "mqtt";
-    version = "0.8.16";
+    version = "0.8.17";
     format = "setuptools";
 
     src = fetchFromGitHub {
       owner = "OctoPrint";
       repo = "OctoPrint-MQTT";
       rev = version;
-      sha256 = "sha256-K8DydzmsDzWn5GXpxPGvAHDFpgk/mbyVBflCgOoB94U=";
+      sha256 = "sha256-+6pOdBew38NbYOV1/syJdw+4tP1I+sJRuiDXqelef34=";
     };
 
     propagatedBuildInputs = with super; [ paho-mqtt ];
