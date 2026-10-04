From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] discord: drop libunity dependency
Date: Sun, 04 Oct 2026 14:58:19 +0000
Message-ID: <570175.patch.2a0f88b2587b@nixpkgs.nixlore.dev>
In-Reply-To: <570175@nixpkgs.nixlore.dev>
References: <570175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570175/commits/2a0f88b2587b9dd937495b7baa130e832de63b3b
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libunity used to be used for notification features until Electron 44.
See https://github.com/electron/electron/pull/51649 for the upstream removal PR.
---
 pkgs/by-name/di/discord/linux.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/di/discord/linux.nix b/pkgs/by-name/di/discord/linux.nix
index 3f9782c147e2..1c6fbbe47a68 100644
--- a/pkgs/by-name/di/discord/linux.nix
+++ b/pkgs/by-name/di/discord/linux.nix
@@ -65,7 +65,6 @@
   libglvnd,
   libnotify,
   libxcomposite,
-  libunity,
   libva,
   libxcursor,
   libxext,
@@ -117,7 +116,6 @@ let
         libnotify
         libx11
         libxcomposite
-        libunity
         libuuid
         libva
         libxcursor
