From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant.tests.components.conversation: re-enable test_error_no_device_on_floor
Date: Sun, 05 Apr 2026 18:22:47 +0000
Message-ID: <507016.patch.2f47d22fe192@nixpkgs.nixlore.dev>
In-Reply-To: <507016@nixpkgs.nixlore.dev>
References: <507016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507016/commits/2f47d22fe192f451f9ea4d9703bc7a2ef7ac8a91
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed upstream by intents bump to 2026.2.13 in home-assistant/core#162959.
---
 pkgs/servers/home-assistant/tests.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/servers/home-assistant/tests.nix b/pkgs/servers/home-assistant/tests.nix
index 7f8992f7c8bf..3012c43989b1 100644
--- a/pkgs/servers/home-assistant/tests.nix
+++ b/pkgs/servers/home-assistant/tests.nix
@@ -139,10 +139,6 @@ let
   };
 
   extraDisabledTests = {
-    conversation = [
-      # intent fixture mismatch
-      "test_error_no_device_on_floor"
-    ];
     ecovacs = [
       # Translation not found for vacuum
       "test_raise_segment_changed_issue"
