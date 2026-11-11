From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] telegram-desktop: 7.4.1 -> 7.4.2
Date: Wed, 11 Nov 2026 01:04:32 +0000
Message-ID: <586511.patch.dfdb232b8122@nixpkgs.nixlore.dev>
In-Reply-To: <586511@nixpkgs.nixlore.dev>
References: <586511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586511/commits/dfdb232b81228c3ccafe97a0d7592e2df2096618
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/telegramdesktop/tdesktop/compare/v7.4.1...v7.4.2

Changelog: https://github.com/telegramdesktop/tdesktop/releases/tag/v7.4.2
---
 .../telegram/telegram-desktop/unwrapped.nix                   | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
index fa0716b7ab87..2bd35d6e244b 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
@@ -50,14 +50,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "telegram-desktop-unwrapped";
-  version = "7.4.1";
+  version = "7.4.2";
 
   src = fetchFromGitHub {
     owner = "telegramdesktop";
     repo = "tdesktop";
     rev = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-s4+nS5baMv2QvVrp9d+bRLWB8ihufLLin2e40BcRAzM=";
+    hash = "sha256-SOtWz97Sm1hMV6AGxzBI5SP9rQAfK0/wtbIOT4rO01g=";
   };
 
   nativeBuildInputs = [
