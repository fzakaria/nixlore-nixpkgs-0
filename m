From: "RTUnreal" <unreal@rtinf.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] icu*: add license
Date: Sat, 26 Sep 2026 16:01:07 +0000
Message-ID: <567198.patch.c96e84833638@nixpkgs.nixlore.dev>
In-Reply-To: <567198@nixpkgs.nixlore.dev>
References: <567198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567198/commits/c96e84833638c5176b9558b1d84ff0ca4f358984
X-GitHub-Login: RTUnreal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/icu/make-icu.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/icu/make-icu.nix b/pkgs/development/libraries/icu/make-icu.nix
index 7dd0310648ea..b5118f833ba1 100644
--- a/pkgs/development/libraries/icu/make-icu.nix
+++ b/pkgs/development/libraries/icu/make-icu.nix
@@ -88,6 +88,7 @@ let
       description = "Unicode and globalization support library";
       homepage = "https://icu.unicode.org/";
       maintainers = with lib.maintainers; [ raskin ];
+      license = lib.licenses.unicode-30;
       pkgConfigModules = [
         "icu-i18n"
         "icu-io"
