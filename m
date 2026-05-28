From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] vlc: add donationPage
Date: Thu, 28 May 2026 05:41:30 +0000
Message-ID: <525112.patch.e898225914fe@nixpkgs.nixlore.dev>
In-Reply-To: <525112@nixpkgs.nixlore.dev>
References: <525112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525112/commits/e898225914fe39985459fa395439649485f8fc7f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good software deserves our money.

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
(cherry picked from commit 98f712b1fffab4024fec9cd801d3399f76aecdd5)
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
