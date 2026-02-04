From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] isle-portable.unwrapped: remove addrSan option
Date: Wed, 04 Feb 2026 03:05:52 +0000
Message-ID: <486810.patch.068e97ac5ce0@nixpkgs.nixlore.dev>
In-Reply-To: <486810@nixpkgs.nixlore.dev>
References: <486810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486810/commits/068e97ac5ce0942acc045fe4bd1f6ebe25491fe8
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isle-portable/unwrapped.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/is/isle-portable/unwrapped.nix b/pkgs/by-name/is/isle-portable/unwrapped.nix
index d8846fcc8a54..825b9e9bad5a 100644
--- a/pkgs/by-name/is/isle-portable/unwrapped.nix
+++ b/pkgs/by-name/is/isle-portable/unwrapped.nix
@@ -32,7 +32,6 @@
 
   # Options
   imguiDebug ? false,
-  addrSan ? false,
   emscriptenHost ? "",
 }:
 stdenv.mkDerivation (finalAttrs: {
