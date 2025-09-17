From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/20] windows.mingw_w64: Remove unused windows input
Date: Wed, 17 Sep 2025 21:40:34 +0000
Message-ID: <443874.patch.ec62ccc64bb7@nixpkgs.nixlore.dev>
In-Reply-To: <443874@nixpkgs.nixlore.dev>
References: <443874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443874/commits/ec62ccc64bb7282bc7556c6b46257d9e7cd559c1
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/windows/mingw-w64/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/os-specific/windows/mingw-w64/default.nix b/pkgs/os-specific/windows/mingw-w64/default.nix
index d183f505b3c6..e87daf534287 100644
--- a/pkgs/os-specific/windows/mingw-w64/default.nix
+++ b/pkgs/os-specific/windows/mingw-w64/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   stdenv,
-  windows,
   autoreconfHook,
   mingw_w64_headers,
   crt ? stdenv.hostPlatform.libc,
