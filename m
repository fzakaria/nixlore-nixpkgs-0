From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/51] paperclip: pin redacted startup diagnostic candidate
Date: Sat, 26 Sep 2026 21:01:05 +0000
Message-ID: <567242.patch.771a4fdd1cc1@nixpkgs.nixlore.dev>
In-Reply-To: <567242@nixpkgs.nixlore.dev>
References: <567242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567242/commits/771a4fdd1cc18b4438ccad586bc0a134c0292144
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paperclip/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/paperclip/package.nix b/pkgs/by-name/pa/paperclip/package.nix
index 515893367d13..0dea2d1aff8e 100644
--- a/pkgs/by-name/pa/paperclip/package.nix
+++ b/pkgs/by-name/pa/paperclip/package.nix
@@ -33,8 +33,8 @@ let
   src = fetchFromGitHub {
     owner = "caniko";
     repo = "paperclip";
-    rev = "9dbfbbc727f475fea889118b0a3db36ee6bef834";
-    hash = "sha256-KX4t7SiyMGblx/eF8YDDpe0ikefiigTZa7wmdEJlcK4=";
+    rev = "1832a4326465dd2f0dbfbf43cd3bad6bf8375dd9";
+    hash = "sha256-qXtxp7JVyV/N8Lg6KXDFiPOnSbGeuYEIBmdNFuADhMs=";
   };
   runtimePath = lib.makeBinPath [
     coreutils
