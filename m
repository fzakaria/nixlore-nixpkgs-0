From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hey-mail: 1.3.9 -> 1.3.10
Date: Sat, 28 Nov 2026 17:08:08 +0000
Message-ID: <594639.patch.a10ff2b6a357@nixpkgs.nixlore.dev>
In-Reply-To: <594639@nixpkgs.nixlore.dev>
References: <594639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594639/commits/a10ff2b6a357dbc155ec54e34956d548e784b7eb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b790b5a6d5621b7ce0cde243965b1cc8dc734f7f)
---
 pkgs/by-name/he/hey-mail/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/he/hey-mail/package.nix b/pkgs/by-name/he/hey-mail/package.nix
index db13c4d9a51a..6c5d55f333bd 100644
--- a/pkgs/by-name/he/hey-mail/package.nix
+++ b/pkgs/by-name/he/hey-mail/package.nix
@@ -92,12 +92,12 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "hey-mail";
-  version = "1.3.9";
-  rev = "36";
+  version = "1.3.10";
+  rev = "37";
 
   src = fetchurl {
     url = "https://api.snapcraft.io/api/v1/snaps/download/lfWUNpR7PrPGsDfuxIhVxbj0wZHoH7bK_${finalAttrs.rev}.snap";
-    hash = "sha512-GPC3zd0B21CbFb5TuQ+7cZ0HZ87pnEePaMAkczd17yOfW9F0VEq3WuU4RepokOYBgteRL7tiJ71rbks+dEpI3A==";
+    hash = "sha512-fNW5YVf7QJG0RjDyH8yhqOAiA8y5Q2qrK6qvFL+DqQOU1IGKRNbqm8b6+gJX4FkSjvF/XKpx+Yt4bmJbWdNwVQ==";
   };
 
   nativeBuildInputs = [
