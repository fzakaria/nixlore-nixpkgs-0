From: "kira" <67888720+koffydrop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] revert "discord: remove libunity dependency"
Date: Mon, 22 Sep 2025 15:36:13 +0000
Message-ID: <445254.patch.a18ac4f09898@nixpkgs.nixlore.dev>
In-Reply-To: <445254@nixpkgs.nixlore.dev>
References: <445254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445254/commits/a18ac4f09898639958d7081321d90d67b5990274
X-GitHub-Login: koffydrop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/discord/linux.nix             | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/instant-messengers/discord/linux.nix b/pkgs/applications/networking/instant-messengers/discord/linux.nix
index 5b192aa1c986..0c6426ca3f8b 100644
--- a/pkgs/applications/networking/instant-messengers/discord/linux.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/linux.nix
@@ -54,6 +54,7 @@
   pipewire,
   python3,
   runCommand,
+  libunity,
   speechd-minimal,
   wayland,
   branch,
@@ -152,6 +153,7 @@ stdenv.mkDerivation (finalAttrs: {
       libnotify
       libX11
       libXcomposite
+      libunity
       libuuid
       libXcursor
       libXdamage
