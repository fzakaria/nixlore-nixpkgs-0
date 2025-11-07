From: "Yarny0" <41838844+Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tsm-client: 8.1.27.0 -> 8.1.27.1
Date: Fri, 07 Nov 2025 11:11:48 +0000
Message-ID: <459427.patch.0ba1c4b65801@nixpkgs.nixlore.dev>
In-Reply-To: <459427@nixpkgs.nixlore.dev>
References: <459427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459427/commits/0ba1c4b65801990d5e4af59027a71a317abbe2b7
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't find release notes or "What's new".
I guess if such a page exists,
it is hidden behind some IBM login portal.
---
 pkgs/by-name/ts/tsm-client/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ts/tsm-client/package.nix b/pkgs/by-name/ts/tsm-client/package.nix
index 574c69a78469..b7175e36260b 100644
--- a/pkgs/by-name/ts/tsm-client/package.nix
+++ b/pkgs/by-name/ts/tsm-client/package.nix
@@ -91,10 +91,10 @@ let
 
   unwrapped = stdenv.mkDerivation (finalAttrs: {
     name = "tsm-client-${finalAttrs.version}-unwrapped";
-    version = "8.1.27.0";
+    version = "8.1.27.1";
     src = fetchurl {
       url = mkSrcUrl finalAttrs.version;
-      hash = "sha512-nbQHoD7fUp4qBTgRJ6nHXF4PsZRTin7FGPi340jKc73O/9DCNb1JQG/gY+B2xzPM2g6agqWu/MX5J+Wt0nOEkA==";
+      hash = "sha512-s7arnrbZoNvU3NX53coD8ugw7+cJQswWX0qctVZqWcSHN0FgexXYmRq3kt90KfjShMjcOGAHJhqCKKmukbIYjg==";
     };
     inherit meta passthru;
 
