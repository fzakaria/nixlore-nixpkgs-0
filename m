From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/59] sddm: allow building without layer-shell-qt
Date: Sat, 02 Aug 2025 07:02:13 +0000
Message-ID: <430298.patch.80bbc0fe04b8@nixpkgs.nixlore.dev>
In-Reply-To: <430298@nixpkgs.nixlore.dev>
References: <430298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430298/commits/80bbc0fe04b8fa709c9159c93a5f85c58eda6c93
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're about to not have it on Qt5.
---
 pkgs/applications/display-managers/sddm/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/display-managers/sddm/default.nix b/pkgs/applications/display-managers/sddm/default.nix
index 23ba6006d737..902d0e38d62a 100644
--- a/pkgs/applications/display-managers/sddm/default.nix
+++ b/pkgs/applications/display-managers/sddm/default.nix
@@ -2,7 +2,7 @@
   lib,
   callPackage,
   runCommand,
-  layer-shell-qt,
+  layer-shell-qt ? null,
   qtwayland,
   wrapQtAppsHook,
   unwrapped ? callPackage ./unwrapped.nix { },
