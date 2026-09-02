From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/16] discord: adjust desktop entry
Date: Wed, 02 Sep 2026 19:37:56 +0000
Message-ID: <559257.patch.05e84893e9b4@nixpkgs.nixlore.dev>
In-Reply-To: <559257@nixpkgs.nixlore.dev>
References: <559257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559257/commits/05e84893e9b4a8620e0aa45d6b9d8adedc851232
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ca75742496ade81a53998c2b46fde31d460b7dd2)
---
 .../networking/instant-messengers/discord/linux.nix            | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/discord/linux.nix b/pkgs/applications/networking/instant-messengers/discord/linux.nix
index 5400bb2e5ace..76e6a67c1a48 100644
--- a/pkgs/applications/networking/instant-messengers/discord/linux.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/linux.nix
@@ -305,7 +305,8 @@ stdenv.mkDerivation (finalAttrs: {
     exec = binaryName;
     icon = pname;
     inherit desktopName;
-    genericName = meta.description;
+    comment = meta.description;
+    genericName = "Instant Messenger";
     categories = [
       "Network"
       "InstantMessaging"
