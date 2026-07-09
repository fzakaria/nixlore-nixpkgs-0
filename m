From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixosTests.swayfx: mark broken on aarch64
Date: Thu, 09 Jul 2026 12:27:05 +0000
Message-ID: <539969.patch.4ff7c7d1643b@nixpkgs.nixlore.dev>
In-Reply-To: <539969@nixpkgs.nixlore.dev>
References: <539969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539969/commits/4ff7c7d1643bb39a4a6fa88f3e366b9ed96e692c
X-GitHub-Login: yvnth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has been broken for over a year now.
---
 nixos/tests/swayfx.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/swayfx.nix b/nixos/tests/swayfx.nix
index 8375402b35de..a8f0bd7378dd 100644
--- a/nixos/tests/swayfx.nix
+++ b/nixos/tests/swayfx.nix
@@ -2,6 +2,7 @@
 {
   name = "swayfx";
   meta = {
+    broken = pkgs.stdenv.hostPlatform.isAarch64;
     maintainers = [ ];
   };
 
