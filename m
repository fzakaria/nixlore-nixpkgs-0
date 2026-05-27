From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] vlc: add donationPage
Date: Wed, 27 May 2026 07:23:17 +0000
Message-ID: <524711.patch.98f712b1fffa@nixpkgs.nixlore.dev>
In-Reply-To: <524711@nixpkgs.nixlore.dev>
References: <524711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524711/commits/98f712b1fffab4024fec9cd801d3399f76aecdd5
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good software deserves our money.

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/vl/vlc/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/vl/vlc/package.nix b/pkgs/by-name/vl/vlc/package.nix
index 77fa2e334641..5174bf62351b 100644
--- a/pkgs/by-name/vl/vlc/package.nix
+++ b/pkgs/by-name/vl/vlc/package.nix
@@ -314,6 +314,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Cross-platform media player and streaming server";
     homepage = "https://www.videolan.org/vlc/";
+    donationPage = "https://www.videolan.org/contribute.html#money";
     license = lib.licenses.lgpl21Plus;
     maintainers = [ ];
     platforms = lib.platforms.linux;
