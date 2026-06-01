From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zulip: electron 39 -> 40, ref #521305
Date: Mon, 01 Jun 2026 21:57:23 +0000
Message-ID: <526892.patch.ca971b58d708@nixpkgs.nixlore.dev>
In-Reply-To: <526892@nixpkgs.nixlore.dev>
References: <526892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526892/commits/ca971b58d708859036c261aef8d8a7f4f71e168c
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

didn't find upstream refs, nor nixpkgs reasons why it is on 39.
updated to 40, used a bit, seems to work fine.
---
 pkgs/by-name/zu/zulip/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zu/zulip/package.nix b/pkgs/by-name/zu/zulip/package.nix
index 14cd14a49b54..19f299933a51 100644
--- a/pkgs/by-name/zu/zulip/package.nix
+++ b/pkgs/by-name/zu/zulip/package.nix
@@ -7,14 +7,14 @@
   pnpm_10_29_2,
   pnpmConfigHook,
   python3,
-  electron_39,
+  electron_40,
   makeDesktopItem,
   makeBinaryWrapper,
   copyDesktopItems,
 }:
 
 let
-  electron = electron_39;
+  electron = electron_40;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "zulip";
