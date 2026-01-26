From: "Nick Gerace" <nickagerace@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove nickgerace (incl. "reindeer")
Date: Mon, 26 Jan 2026 14:27:29 +0000
Message-ID: <484037.patch.4392ab3c2fa2@nixpkgs.nixlore.dev>
In-Reply-To: <484037@nixpkgs.nixlore.dev>
References: <484037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484037/commits/4392ab3c2fa274d4ffc288c116eae1323c21aa75
X-GitHub-Login: nickgerace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Remove nickgerace as maintainer of the "reindeer" Rust CLI package
  (for use with buck2)
- Remove nickgerace from the maintainers list as there are no other
  packages being maintained by nickgerace

Signed-off-by: Nick Gerace <nickagerace@gmail.com>
---
 maintainers/maintainer-list.nix      | 5 -----
 pkgs/by-name/re/reindeer/package.nix | 2 +-
 2 files changed, 1 insertion(+), 6 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 006ca49d55c8..3132ba29a39e 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -18729,11 +18729,6 @@
     github = "NickCao";
     githubId = 15247171;
   };
-  nickgerace = {
-    name = "Nick Gerace";
-    github = "nickgerace";
-    githubId = 39320683;
-  };
   nickhu = {
     email = "me@nickhu.co.uk";
     github = "NickHu";
diff --git a/pkgs/by-name/re/reindeer/package.nix b/pkgs/by-name/re/reindeer/package.nix
index 9651f5b863ed..227d8dc57305 100644
--- a/pkgs/by-name/re/reindeer/package.nix
+++ b/pkgs/by-name/re/reindeer/package.nix
@@ -31,6 +31,6 @@ rustPlatform.buildRustPackage rec {
     mainProgram = "reindeer";
     homepage = "https://github.com/facebookincubator/reindeer";
     license = with lib.licenses; [ mit ];
-    maintainers = with lib.maintainers; [ nickgerace ];
+    maintainers = [ ];
   };
 }
