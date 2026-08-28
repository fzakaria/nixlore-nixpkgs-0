From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tachyon: add riscv64-linux support
Date: Fri, 28 Aug 2026 12:51:42 +0000
Message-ID: <557372.patch.1f00199a26f4@nixpkgs.nixlore.dev>
In-Reply-To: <557372@nixpkgs.nixlore.dev>
References: <557372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557372/commits/1f00199a26f4b2b6736a93be0be763771b57284d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8fc3c3a8caa534abb244f01d94f678c2b011d33f)
---
 pkgs/by-name/ta/tachyon/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ta/tachyon/package.nix b/pkgs/by-name/ta/tachyon/package.nix
index 23a06adda1db..f18bf083cd27 100644
--- a/pkgs/by-name/ta/tachyon/package.nix
+++ b/pkgs/by-name/ta/tachyon/package.nix
@@ -46,6 +46,8 @@ stdenv.mkDerivation rec {
       "linux-arm"
     else if stdenv.hostPlatform.system == "armv7l-linux" then
       "linux-arm"
+    else if stdenv.hostPlatform.system == "riscv64-linux" then
+      "linux-arm"
     else if stdenv.hostPlatform.system == "aarch64-darwin" then
       "macosx"
     else if stdenv.hostPlatform.system == "x86_64-darwin" then
