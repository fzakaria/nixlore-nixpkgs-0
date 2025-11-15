From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/18] gtk4: remove unused parameter darwinMinVersionHook
Date: Sat, 15 Nov 2025 19:34:32 +0000
Message-ID: <462019.patch.eae9b3ea5068@nixpkgs.nixlore.dev>
In-Reply-To: <462019@nixpkgs.nixlore.dev>
References: <462019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462019/commits/eae9b3ea5068ffbc89e2bb176fd92e50d39015e4
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gtk/4.x.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/libraries/gtk/4.x.nix b/pkgs/development/libraries/gtk/4.x.nix
index 9b5a9daaa063..48baa313f3ca 100644
--- a/pkgs/development/libraries/gtk/4.x.nix
+++ b/pkgs/development/libraries/gtk/4.x.nix
@@ -55,7 +55,6 @@
   libexecinfo,
   broadwaySupport ? true,
   testers,
-  darwinMinVersionHook,
 }:
 
 let
