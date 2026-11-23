From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/27] home-assistant-custom-components.blitzortung: 1.8.0 -> 1.9.0
Date: Mon, 23 Nov 2026 23:07:44 +0000
Message-ID: <592317.patch.f0b5ce39a006@nixpkgs.nixlore.dev>
In-Reply-To: <592317@nixpkgs.nixlore.dev>
References: <592317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592317/commits/f0b5ce39a006d65079a42720e795b02529f336a1
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mrk-its/homeassistant-blitzortung/compare/v1.8.0...v1.9.0

Changelog: https://github.com/mrk-its/homeassistant-blitzortung/releases/tag/v1.9.0
---
 .../home-assistant/custom-components/blitzortung/package.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/blitzortung/package.nix b/pkgs/servers/home-assistant/custom-components/blitzortung/package.nix
index 6c3e229ebe7f..431cf4b49c14 100644
--- a/pkgs/servers/home-assistant/custom-components/blitzortung/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/blitzortung/package.nix
@@ -11,13 +11,13 @@
 buildHomeAssistantComponent (finalAttrs: {
   owner = "mrk-its";
   domain = "blitzortung";
-  version = "1.8.0";
+  version = "1.9.0";
 
   src = fetchFromGitHub {
     owner = "mrk-its";
     repo = "homeassistant-blitzortung";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7xHGfLQQyBcle43FJ9cW2cmSsCph1bfRht/7T23G2tE=";
+    hash = "sha256-EVERX+cdBN04K2lS04zAfoQz6mElQ1ObyMF9Mi/0d8c=";
   };
 
   dependencies = [
