From: "fazzi" <faaris.ansari@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] discord: add libva to libPath
Date: Sat, 20 Sep 2025 18:05:20 +0000
Message-ID: <444722.patch.2e4e429f48f7@nixpkgs.nixlore.dev>
In-Reply-To: <444722@nixpkgs.nixlore.dev>
References: <444722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444722/commits/2e4e429f48f7760f72fa15cc9db9668e7d0159da
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/discord/linux.nix             | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/instant-messengers/discord/linux.nix b/pkgs/applications/networking/instant-messengers/discord/linux.nix
index 5b192aa1c986..b155fb04376a 100644
--- a/pkgs/applications/networking/instant-messengers/discord/linux.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/linux.nix
@@ -30,6 +30,7 @@
   libnotify,
   libpulseaudio,
   libuuid,
+  libva,
   libX11,
   libXScrnSaver,
   libXcomposite,
@@ -153,6 +154,7 @@ stdenv.mkDerivation (finalAttrs: {
       libX11
       libXcomposite
       libuuid
+      libva
       libXcursor
       libXdamage
       libXext
