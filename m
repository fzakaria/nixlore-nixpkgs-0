From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] telegram-desktop: use system libfido2
Date: Thu, 06 Aug 2026 17:12:26 +0000
Message-ID: <549936.patch.66104fad19fe@nixpkgs.nixlore.dev>
In-Reply-To: <549936@nixpkgs.nixlore.dev>
References: <549936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549936/commits/66104fad19feabe258052c64bf345b45f9746a8c
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/telegram/telegram-desktop/unwrapped.nix  | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
index 9a63c2fa457a..55d16f978c84 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
@@ -29,6 +29,7 @@
   boost,
   ada,
   cmark-gfm,
+  libfido2,
   libavif,
   libheif,
   libjxl,
@@ -83,6 +84,7 @@ stdenv.mkDerivation (finalAttrs: {
     boost
     ada
     cmark-gfm
+    libfido2
     (tdlib.override { tde2eOnly = true; })
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
