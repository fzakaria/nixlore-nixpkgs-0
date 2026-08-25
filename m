From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libasn1c: 0.9.38 -> 0.9.39
Date: Tue, 25 Aug 2026 01:01:28 +0000
Message-ID: <556268.patch.4c423007cdc4@nixpkgs.nixlore.dev>
In-Reply-To: <556268@nixpkgs.nixlore.dev>
References: <556268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556268/commits/4c423007cdc4b1131cbc45598c61c2eebf4ec84a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libasn1c/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libasn1c/package.nix b/pkgs/by-name/li/libasn1c/package.nix
index 941eacf4ea6d..a3d937cb5d98 100644
--- a/pkgs/by-name/li/libasn1c/package.nix
+++ b/pkgs/by-name/li/libasn1c/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libasn1c";
-  version = "0.9.38";
+  version = "0.9.39";
 
   src = fetchFromGitHub {
     owner = "osmocom";
     repo = "libasn1c";
     tag = finalAttrs.version;
-    hash = "sha256-cnXcUvP6WwHVvpdsIVsMkizlLyg9KMwVj8XYX/nIfic=";
+    hash = "sha256-+0Mx7LjI82p4/afeUXoC2N82oOJwa8FKJ4E+5U2wJUo=";
   };
 
   postPatch = ''
