From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/22] home-assistant-custom-components.dreo: 1.8.4 -> 1.8.8
Date: Sat, 16 May 2026 01:52:57 +0000
Message-ID: <520687.patch.4d927e58d6aa@nixpkgs.nixlore.dev>
In-Reply-To: <520687@nixpkgs.nixlore.dev>
References: <520687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520687/commits/4d927e58d6aa037c286b49cee5b0847c2ba1c65d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/JeffSteinbok/hass-dreo/compare/v1.8.4...v1.8.8

Changelog: https://github.com/JeffSteinbok/hass-dreo/releases/tag/v1.8.8
---
 .../servers/home-assistant/custom-components/dreo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/dreo/package.nix b/pkgs/servers/home-assistant/custom-components/dreo/package.nix
index fea18ded82c5..4196f923bf01 100644
--- a/pkgs/servers/home-assistant/custom-components/dreo/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/dreo/package.nix
@@ -12,13 +12,13 @@
 buildHomeAssistantComponent rec {
   owner = "JeffSteinbok";
   domain = "dreo";
-  version = "1.8.4";
+  version = "1.8.8";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "hass-dreo";
     tag = "v${version}";
-    hash = "sha256-jfYWkqoSAuDDTqnUypbR/KOrF0kWQpjC2gDyle57bjk=";
+    hash = "sha256-ryatIbmaZThytYib5aMt1Kicvuk+WurxDlcP8OK+BXA=";
   };
 
   dependencies = [ websockets ];
