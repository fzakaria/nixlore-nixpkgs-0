From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] telegram-desktop: add cmark-gfm to buildInputs
Date: Tue, 14 Jul 2026 20:02:46 +0000
Message-ID: <541925.patch.2f1666002cc4@nixpkgs.nixlore.dev>
In-Reply-To: <541925@nixpkgs.nixlore.dev>
References: <541925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541925/commits/2f1666002cc49043e81d38f6bbefa71473fd9506
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be used instead of the bundled version
---
 .../instant-messengers/telegram/telegram-desktop/unwrapped.nix  | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
index 28f9d449db8f..b9f2fdbf2e53 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
@@ -28,6 +28,7 @@
   microsoft-gsl,
   boost,
   ada,
+  cmark-gfm,
   libavif,
   libheif,
   libjxl,
@@ -87,6 +88,7 @@ stdenv.mkDerivation (finalAttrs: {
     microsoft-gsl
     boost
     ada
+    cmark-gfm
     (tdlib.override { tde2eOnly = true; })
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
