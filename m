From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] nixos/home-assistant: allow serial for zbt1/zbt2
Date: Fri, 24 Jul 2026 23:53:35 +0000
Message-ID: <545439.patch.6c534f04d3a3@nixpkgs.nixlore.dev>
In-Reply-To: <545439@nixpkgs.nixlore.dev>
References: <545439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545439/commits/6c534f04d3a3e6291952fae6504a3d3944893d94
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They use universal silabs flasher for updates over serial.
---
 nixos/modules/services/home-automation/home-assistant.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
index 382c09cb0fa3..083199a784e3 100644
--- a/nixos/modules/services/home-automation/home-assistant.nix
+++ b/nixos/modules/services/home-automation/home-assistant.nix
@@ -242,7 +242,9 @@ let
     "elkm1"
     "elv"
     "enocean"
+    "homeassistant_connect_zbt2"
     "homeassistant_hardware"
+    "homeassistant_sky_connect"
     "homeassistant_yellow"
     "firmata"
     "flexit"
