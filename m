From: "Jared Biel" <jbiel@bushelpowered.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php84: 8.4.25 -> 8.4.26
Date: Sat, 26 Sep 2026 04:02:14 +0000
Message-ID: <567049.patch.eb2d9129bd97@nixpkgs.nixlore.dev>
In-Reply-To: <567049@nixpkgs.nixlore.dev>
References: <567049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567049/commits/eb2d9129bd9784275fb4dd1734ce3c6f329d8079
X-GitHub-Login: jbiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/php/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
index 47f139dd04c0..d426bf2921af 100644
--- a/pkgs/development/interpreters/php/default.nix
+++ b/pkgs/development/interpreters/php/default.nix
@@ -74,8 +74,8 @@ in
     hash = "sha256-+cn00M12ksbj2jY81MpyqCakmuGPXtQwtvyue8KIHhg=";
   };
   php84 = mkPhp {
-    version = "8.4.25";
-    hash = "sha256-lSzMF4Uma5WPSh3PxYDgjqu7efRCItHv8ZK82Y2R9uM=";
+    version = "8.4.26";
+    hash = "sha256-QglpTXsPY8RaN3PgfNwrv8cSSSZaXZUbH/U+EUftxco=";
   };
   php85 = mkPhp {
     version = "8.5.10";
