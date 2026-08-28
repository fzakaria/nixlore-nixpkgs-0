From: "Kirill A. Korinsky" <kirill@korins.ky>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spidermonkey: drop myself as maintainer
Date: Fri, 28 Aug 2026 00:48:58 +0000
Message-ID: <557209.patch.f12baedf5f4c@nixpkgs.nixlore.dev>
In-Reply-To: <557209@nixpkgs.nixlore.dev>
References: <557209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557209/commits/f12baedf5f4c8b52b1b3f368241c6a655246a8c7
X-GitHub-Login: catap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/spidermonkey/common.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/interpreters/spidermonkey/common.nix b/pkgs/development/interpreters/spidermonkey/common.nix
index 785f5527b09e..ce40596eb668 100644
--- a/pkgs/development/interpreters/spidermonkey/common.nix
+++ b/pkgs/development/interpreters/spidermonkey/common.nix
@@ -179,7 +179,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://spidermonkey.dev/";
     license = lib.licenses.mpl20;
     maintainers = with lib.maintainers; [
-      catap
       bobby285271
     ];
     platforms = lib.platforms.unix;
