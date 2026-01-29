From: "Cory Dolphin" <corydolphin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] memtier-benchmark: adds Darwin/macOS support
Date: Thu, 29 Jan 2026 20:03:28 +0000
Message-ID: <485124.patch.6864eea99eb2@nixpkgs.nixlore.dev>
In-Reply-To: <485124@nixpkgs.nixlore.dev>
References: <485124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485124/commits/6864eea99eb2b782dc958e79f45a3b2283b3e5de
X-GitHub-Login: corydolphin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream github repo for memtier-benchmark supports building for Darwin/macOS and all of the dependencies included in this flake also support it.
---
 pkgs/by-name/me/memtier-benchmark/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/me/memtier-benchmark/package.nix b/pkgs/by-name/me/memtier-benchmark/package.nix
index c0c5546aabef..a1b9ccb78f5c 100644
--- a/pkgs/by-name/me/memtier-benchmark/package.nix
+++ b/pkgs/by-name/me/memtier-benchmark/package.nix
@@ -41,7 +41,7 @@ stdenv.mkDerivation rec {
     description = "Redis and Memcached traffic generation and benchmarking tool";
     homepage = "https://github.com/redislabs/memtier_benchmark";
     license = lib.licenses.gpl2Only;
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ thoughtpolice ];
     mainProgram = "memtier_benchmark";
   };
