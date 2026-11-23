From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/27] home-assistant-custom-components.battery_notes: 3.8.1 -> 3.9.0
Date: Mon, 23 Nov 2026 23:07:40 +0000
Message-ID: <592317.patch.0ee7a070c7a4@nixpkgs.nixlore.dev>
In-Reply-To: <592317@nixpkgs.nixlore.dev>
References: <592317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592317/commits/0ee7a070c7a428d37b85437d9d13286488d05b72
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/andrew-codechimp/HA-Battery-Notes/compare/3.8.1...3.9.0

Changelog: https://github.com/andrew-codechimp/HA-Battery-Notes/releases/tag/3.9.0
---
 .../custom-components/battery_notes/package.nix               | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/battery_notes/package.nix b/pkgs/servers/home-assistant/custom-components/battery_notes/package.nix
index 463514ef66b7..80ec2d6b7553 100644
--- a/pkgs/servers/home-assistant/custom-components/battery_notes/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/battery_notes/package.nix
@@ -7,13 +7,13 @@
 buildHomeAssistantComponent rec {
   owner = "andrew-codechimp";
   domain = "battery_notes";
-  version = "3.8.1";
+  version = "3.9.0";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "HA-Battery-Notes";
     tag = version;
-    hash = "sha256-6KpDzSQURU3jNvV0eQlXxQTiUfuxHoj98HGfEFfGmLI=";
+    hash = "sha256-nGcTCMmigtorlHPW3aaRWdnWiuxyAJhfUqjm6GH/P/0=";
   };
 
   # has no tests
