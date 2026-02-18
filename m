From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.fellow: 1.2.1 -> 1.3.2
Date: Wed, 18 Feb 2026 22:29:29 +0000
Message-ID: <491885.patch.487c806214ea@nixpkgs.nixlore.dev>
In-Reply-To: <491885@nixpkgs.nixlore.dev>
References: <491885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491885/commits/487c806214ea9252285bab147c7467c3d5005d39
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/NewsGuyTor/FellowAiden-HomeAssistant/compare/v1.2.1...v1.3.2

Changelog: https://github.com/NewsGuyTor/FellowAiden-HomeAssistant/releases/tag/v1.3.2
---
 .../home-assistant/custom-components/fellow/package.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/fellow/package.nix b/pkgs/servers/home-assistant/custom-components/fellow/package.nix
index 416bea768d9f..ef9db5551b64 100644
--- a/pkgs/servers/home-assistant/custom-components/fellow/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/fellow/package.nix
@@ -10,13 +10,13 @@
 buildHomeAssistantComponent rec {
   owner = "NewsGuyTor";
   domain = "fellow";
-  version = "1.2.1";
+  version = "1.3.2";
 
   src = fetchFromGitHub {
     owner = "NewsGuyTor";
     repo = "FellowAiden-HomeAssistant";
     tag = "v${version}";
-    hash = "sha256-cGyGobR0lMNReWCxK7RzeqsnYJZQNRPjYqirLHjeCFI=";
+    hash = "sha256-qJizRqHcYQxcONke/++Hjh6yzHNCxfytvAJYXJWoHu8=";
   };
 
   passthru.updateScript = unstableGitUpdater { };
