From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] apacheHttpdPackages.mod_python: unbreak on darwin
Date: Tue, 01 Dec 2026 09:22:01 +0000
Message-ID: <596030.patch.328dfcd4a22b@nixpkgs.nixlore.dev>
In-Reply-To: <596030@nixpkgs.nixlore.dev>
References: <596030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596030/commits/328dfcd4a22b086173228906ef123a687fd457c3
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Crush:copilot/gemini-4-neon
---
 pkgs/servers/http/apache-modules/mod_python/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/servers/http/apache-modules/mod_python/default.nix b/pkgs/servers/http/apache-modules/mod_python/default.nix
index c3b32c2137bd..61d16c4a492e 100644
--- a/pkgs/servers/http/apache-modules/mod_python/default.nix
+++ b/pkgs/servers/http/apache-modules/mod_python/default.nix
@@ -58,6 +58,5 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.unix;
     license = lib.licenses.asl20;
     maintainers = [ ];
-    broken = stdenv.hostPlatform.isDarwin;
   };
 })
