From: "Angel J" <78835633+Iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] signal-desktop: add iamanaws as maintainer
Date: Tue, 24 Feb 2026 16:32:11 +0000
Message-ID: <493702.patch.b6c2e9e8a279@nixpkgs.nixlore.dev>
In-Reply-To: <493702@nixpkgs.nixlore.dev>
References: <493702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493702/commits/b6c2e9e8a279bfc3897d0b61aeceec843e79086a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0457083dfcae5d402930561129b71a507d74cb16)
---
 pkgs/by-name/si/signal-desktop/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/si/signal-desktop/package.nix b/pkgs/by-name/si/signal-desktop/package.nix
index e2f1426fdf9c..f88a8a4b8212 100644
--- a/pkgs/by-name/si/signal-desktop/package.nix
+++ b/pkgs/by-name/si/signal-desktop/package.nix
@@ -293,6 +293,7 @@ stdenv.mkDerivation (finalAttrs: {
       ++ lib.optional withAppleEmojis unfree;
     maintainers = with lib.maintainers; [
       eclairevoyant
+      iamanaws
       marcin-serwin
       teutat3s
     ];
