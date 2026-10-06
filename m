From: "RTUnreal" <unreal@rtinf.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] apacheHttpdPackages.mod_python: add license
Date: Tue, 06 Oct 2026 15:39:41 +0000
Message-ID: <570926.patch.329feb2be1d8@nixpkgs.nixlore.dev>
In-Reply-To: <570926@nixpkgs.nixlore.dev>
References: <570926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570926/commits/329feb2be1d86263f943a30fc3c62fd52dc5aa0f
X-GitHub-Login: RTUnreal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/apache-modules/mod_python/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/http/apache-modules/mod_python/default.nix b/pkgs/servers/http/apache-modules/mod_python/default.nix
index 94ac67648bb9..c3b32c2137bd 100644
--- a/pkgs/servers/http/apache-modules/mod_python/default.nix
+++ b/pkgs/servers/http/apache-modules/mod_python/default.nix
@@ -56,6 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Apache module that embeds the Python interpreter within the server";
     mainProgram = "mod_python";
     platforms = lib.platforms.unix;
+    license = lib.licenses.asl20;
     maintainers = [ ];
     broken = stdenv.hostPlatform.isDarwin;
   };
