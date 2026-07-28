From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ccemux: fix version
Date: Tue, 28 Jul 2026 23:42:00 +0000
Message-ID: <546877.patch.f2521011087c@nixpkgs.nixlore.dev>
In-Reply-To: <546877@nixpkgs.nixlore.dev>
References: <546877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546877/commits/f2521011087c9aae481eb1b66d44f1710dce9a86
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cc/ccemux/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cc/ccemux/package.nix b/pkgs/by-name/cc/ccemux/package.nix
index de4ab522b583..c7ff9f0a6b59 100644
--- a/pkgs/by-name/cc/ccemux/package.nix
+++ b/pkgs/by-name/cc/ccemux/package.nix
@@ -9,7 +9,7 @@
 }:
 
 let
-  version = "unstable-2023-07-08";
+  version = "1.1.0-unstable-2023-07-08";
   rev = "989cfe52a0458b991e0a7d87edec81d3fef472ac";
 
   baseUrl = "https://emux.cc/versions/${lib.substring 0 8 rev}/CCEmuX";
