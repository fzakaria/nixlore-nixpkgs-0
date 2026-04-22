From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] gpredict: drop markuskowa as maintainer
Date: Wed, 22 Apr 2026 19:44:57 +0000
Message-ID: <512498.patch.2249b29368ec@nixpkgs.nixlore.dev>
In-Reply-To: <512498@nixpkgs.nixlore.dev>
References: <512498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512498/commits/2249b29368ece79b875fd4e0dc9728ddc95fc0b0
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpredict/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/gp/gpredict/package.nix b/pkgs/by-name/gp/gpredict/package.nix
index c44036ffd038..bf2811325998 100644
--- a/pkgs/by-name/gp/gpredict/package.nix
+++ b/pkgs/by-name/gp/gpredict/package.nix
@@ -76,7 +76,6 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.linux;
     homepage = "http://gpredict.oz9aec.net/";
     maintainers = with lib.maintainers; [
-      markuskowa
       cmcdragonkai
       pandapip1
     ];
