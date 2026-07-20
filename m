From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/24] telegram-desktop: add cmark-gfm to buildInputs
Date: Mon, 20 Jul 2026 18:13:54 +0000
Message-ID: <543925.patch.38b0e3e071c0@nixpkgs.nixlore.dev>
In-Reply-To: <543925@nixpkgs.nixlore.dev>
References: <543925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543925/commits/38b0e3e071c001b6d5d788d86e756764902b7349
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be used instead of the bundled version

(cherry picked from commit 2f1666002cc49043e81d38f6bbefa71473fd9506)
---
 .../instant-messengers/telegram/telegram-desktop/unwrapped.nix  | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
index 1a68bbb0e8f6..903218de8b30 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
@@ -29,6 +29,7 @@
   microsoft-gsl,
   boost,
   ada,
+  cmark-gfm,
   libavif,
   libheif,
   libjxl,
@@ -84,6 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
     microsoft-gsl
     boost
     ada
+    cmark-gfm
     (tdlib.override { tde2eOnly = true; })
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
