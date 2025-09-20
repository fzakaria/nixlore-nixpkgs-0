From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] aspell: Add bash to buildInputs to patch shebangs
Date: Sat, 20 Sep 2025 19:53:51 +0000
Message-ID: <444755.patch.6ede47aff182@nixpkgs.nixlore.dev>
In-Reply-To: <444755@nixpkgs.nixlore.dev>
References: <444755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444755/commits/6ede47aff1826827a895c959ff71775a54dc1c76
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/aspell/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/as/aspell/package.nix b/pkgs/by-name/as/aspell/package.nix
index 8d0f02505ca1..579a10f4984a 100644
--- a/pkgs/by-name/as/aspell/package.nix
+++ b/pkgs/by-name/as/aspell/package.nix
@@ -7,6 +7,7 @@
   autoreconfHook,
   perl,
   ncurses,
+  bash,
 
   # for tests
   glibc,
@@ -53,6 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     ncurses
     perl
+    bash
   ];
 
   enableParallelBuilding = true;
