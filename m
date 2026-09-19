From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alacritty-theme: 0-unstable-2026-07-10 -> 0-unstable-2026-09-11
Date: Sat, 19 Sep 2026 18:40:41 +0000
Message-ID: <565010.patch.a759cb58e12e@nixpkgs.nixlore.dev>
In-Reply-To: <565010@nixpkgs.nixlore.dev>
References: <565010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565010/commits/a759cb58e12ee72bbce592cc8daf0a995ec69279
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alacritty-theme/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/al/alacritty-theme/package.nix b/pkgs/by-name/al/alacritty-theme/package.nix
index 15713eea5f6a..a1662517296d 100644
--- a/pkgs/by-name/al/alacritty-theme/package.nix
+++ b/pkgs/by-name/al/alacritty-theme/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "alacritty-theme";
-  version = "0-unstable-2026-07-10";
+  version = "0-unstable-2026-09-11";
 
   src = fetchFromGitHub {
     owner = "alacritty";
     repo = "alacritty-theme";
-    rev = "03cce642656759f440c97bb99ce65fc1c5b064a1";
-    hash = "sha256-JfvBUsmw3lRxOj2lb9yVmkRwfUpjJwjBujwztoXtgMY=";
+    rev = "ab88d5a80d676b5dc6157e91aba8067f2078dc94";
+    hash = "sha256-fNkRZhb+dfWXnb1iq3dS9ntwodKQ3lgTbUZ+VQGvffA=";
     sparseCheckout = [ "themes" ];
   };
 
