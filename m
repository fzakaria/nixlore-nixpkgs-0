From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/57] lomiri.lomiri-history-service: 0.6 -> 0.7
Date: Sun, 21 Jun 2026 21:12:16 +0000
Message-ID: <534037.patch.f26108d71c67@nixpkgs.nixlore.dev>
In-Reply-To: <534037@nixpkgs.nixlore.dev>
References: <534037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534037/commits/f26108d71c67dfd7e6b44ad0280badd0b782de52
X-GitHub-Login: daskladas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../lomiri/services/lomiri-history-service/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/lomiri/services/lomiri-history-service/default.nix b/pkgs/desktops/lomiri/services/lomiri-history-service/default.nix
index 7ae4e5037d4d..5badff8f8ab0 100644
--- a/pkgs/desktops/lomiri/services/lomiri-history-service/default.nix
+++ b/pkgs/desktops/lomiri/services/lomiri-history-service/default.nix
@@ -31,13 +31,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "lomiri-history-service";
-  version = "0.6";
+  version = "0.7";
 
   src = fetchFromGitLab {
     owner = "ubports";
     repo = "development/core/history-service";
     rev = finalAttrs.version;
-    hash = "sha256-pcTYuumywTarW+ZciwwvmmBQQH6aq4+FdVjV62VzSZU=";
+    hash = "sha256-DZ6Ob0hMO3iOeNGP7tICeRMVxPl61FgHNPGk1T9HWuI=";
   };
 
   outputs = [
