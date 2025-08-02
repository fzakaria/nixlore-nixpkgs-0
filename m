From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/59] libsForQt5.purpose: remove kaccounts-integration dependency
Date: Sat, 02 Aug 2025 07:02:11 +0000
Message-ID: <430298.patch.aef268e8931e@nixpkgs.nixlore.dev>
In-Reply-To: <430298@nixpkgs.nixlore.dev>
References: <430298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430298/commits/aef268e8931ed196418588b99a53f9f8ebf5044c
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

About to be dropped, not very useful.
---
 pkgs/development/libraries/kde-frameworks/purpose.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/libraries/kde-frameworks/purpose.nix b/pkgs/development/libraries/kde-frameworks/purpose.nix
index da2990bff7a4..41de202c3eed 100644
--- a/pkgs/development/libraries/kde-frameworks/purpose.nix
+++ b/pkgs/development/libraries/kde-frameworks/purpose.nix
@@ -5,7 +5,6 @@
   qtbase,
   accounts-qt,
   qtdeclarative,
-  kaccounts-integration,
   kconfig,
   kcoreaddons,
   ki18n,
@@ -24,7 +23,6 @@ mkDerivation {
     qtbase
     accounts-qt
     qtdeclarative
-    kaccounts-integration
     kconfig
     kcoreaddons
     ki18n
