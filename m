From: "Naxdy" <naxdy@naxdy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] linphonePackages: remove thibaultlemaire as maintainer
Date: Sat, 20 Sep 2025 11:26:12 +0000
Message-ID: <444603.patch.4259a9ca28d2@nixpkgs.nixlore.dev>
In-Reply-To: <444603@nixpkgs.nixlore.dev>
References: <444603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444603/commits/4259a9ca28d26f6835901f5f9d59e9cd5537fa5c
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As per wishes, see:
https://github.com/NixOS/nixpkgs/pull/444603#pullrequestreview-3261894742
---
 .../networking/instant-messengers/linphone/bc-decaf/default.nix  | 1 -
 .../networking/instant-messengers/linphone/bc-soci/default.nix   | 1 -
 2 files changed, 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/linphone/bc-decaf/default.nix b/pkgs/applications/networking/instant-messengers/linphone/bc-decaf/default.nix
index 5a7512969640..b873fc0aea1a 100644
--- a/pkgs/applications/networking/instant-messengers/linphone/bc-decaf/default.nix
+++ b/pkgs/applications/networking/instant-messengers/linphone/bc-decaf/default.nix
@@ -37,7 +37,6 @@ stdenv.mkDerivation {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       naxdy
-      thibaultlemaire
     ];
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/applications/networking/instant-messengers/linphone/bc-soci/default.nix b/pkgs/applications/networking/instant-messengers/linphone/bc-soci/default.nix
index 82f0272306bc..cbac097deeda 100644
--- a/pkgs/applications/networking/instant-messengers/linphone/bc-soci/default.nix
+++ b/pkgs/applications/networking/instant-messengers/linphone/bc-soci/default.nix
@@ -51,7 +51,6 @@ stdenv.mkDerivation {
     license = lib.licenses.boost;
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [
-      thibaultlemaire
       naxdy
     ];
   };
