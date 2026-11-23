From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/27] home-assistant-custom-components.arpscan_tracker: 2.1.8 -> 2.2.2
Date: Mon, 23 Nov 2026 23:07:39 +0000
Message-ID: <592317.patch.8c37255b112c@nixpkgs.nixlore.dev>
In-Reply-To: <592317@nixpkgs.nixlore.dev>
References: <592317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592317/commits/8c37255b112ca80eb7ab965900efcaab496be976
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cyberjunky/home-assistant-arpscan_tracker/compare/2.1.8...2.2.2

Changelog: https://github.com/cyberjunky/home-assistant-arpscan_tracker/releases/tag/2.2.2
---
 .../custom-components/arpscan_tracker/package.nix             | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/arpscan_tracker/package.nix b/pkgs/servers/home-assistant/custom-components/arpscan_tracker/package.nix
index a56e4f9a4ac8..f9b3e9938f8f 100644
--- a/pkgs/servers/home-assistant/custom-components/arpscan_tracker/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/arpscan_tracker/package.nix
@@ -9,13 +9,13 @@
 buildHomeAssistantComponent rec {
   owner = "cyberjunky";
   domain = "arpscan_tracker";
-  version = "2.1.8";
+  version = "2.2.2";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "home-assistant-arpscan_tracker";
     tag = version;
-    hash = "sha256-9WurVLLERUSo6guKJDWUQzkszvm9swmcqbYApdhgDFI=";
+    hash = "sha256-IzjqyW5hsbOwJvPykQw7lTbUucQZBY7c1LGkvpz3PQo=";
   };
 
   dependencies = [
