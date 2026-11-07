From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] lemmy-{server,ui}: 0.19.20 -> 0.19.21
Date: Sat, 07 Nov 2026 17:48:38 +0000
Message-ID: <584605.patch.04e186ca4f8f@nixpkgs.nixlore.dev>
In-Reply-To: <584605@nixpkgs.nixlore.dev>
References: <584605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584605/commits/04e186ca4f8ff47db0243b48650040ac55bb73a3
X-GitHub-Login: HotelLima521
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
(cherry picked from commit 7910ba6801b9e253500e637114cdc0c7c807f06d)
---
 pkgs/servers/web-apps/lemmy/pin.json   | 12 ++++++------
 pkgs/servers/web-apps/lemmy/server.nix |  2 +-
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/servers/web-apps/lemmy/pin.json b/pkgs/servers/web-apps/lemmy/pin.json
index 67de1c08e6fb..c085c8334683 100644
--- a/pkgs/servers/web-apps/lemmy/pin.json
+++ b/pkgs/servers/web-apps/lemmy/pin.json
@@ -1,8 +1,8 @@
 {
-  "serverVersion": "0.19.20",
-  "uiVersion": "0.19.20",
-  "serverHash": "sha256-qwc9hu+oCveG6DsBcUt6f2OZt68pogE7/rdG3L+EwJY=",
-  "serverCargoHash": "sha256-Bw64QDL0v6SpcJkukB6lzNrrmsHPstLU/sFtAAbEgXI=",
-  "uiHash": "sha256-hHZWIg7C6ZkJGlWJSNPMnc1rHRR4ZC1N1w3IcknFR5Y=",
-  "uiPNPMDepsHash": "sha256-50IUUymGyaCAeMnWbYJlBytcULr9lvuY9kLVSEqHGL0="
+  "serverVersion": "0.19.21",
+  "uiVersion": "0.19.21",
+  "serverHash": "sha256-8PB3/XoDqzaptwwzqZSZjPYIcEHoasXsKPn1wwIUsEw=",
+  "serverCargoHash": "sha256-GjuP5ci1f6xGGrDkS8KyfP15Owj42YNITfK3T4MuHp0=",
+  "uiHash": "sha256-2M5noLwLo6x44dfrwLkz+X3BUpSiWoXmoahGGT94yak=",
+  "uiPNPMDepsHash": "sha256-hCyA8hKamPKfxJ8nq7wj+teoihhsijBnLGY6KI5DCbg="
 }
diff --git a/pkgs/servers/web-apps/lemmy/server.nix b/pkgs/servers/web-apps/lemmy/server.nix
index 472b4036854b..465881546cf6 100644
--- a/pkgs/servers/web-apps/lemmy/server.nix
+++ b/pkgs/servers/web-apps/lemmy/server.nix
@@ -63,7 +63,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=session_middleware::tests::test_session_auth"
 
     # tests require network access
-    "--skip=scheduled_tasks::tests::test_nodeinfo_mastodon_social"
+    "--skip=scheduled_tasks::tests::test_nodeinfo_mastodon"
     "--skip=scheduled_tasks::tests::test_nodeinfo_lemmy_ml"
   ];
 
