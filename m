From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kxstitch: fix invalid unstable version scheme
Date: Tue, 22 Sep 2026 13:45:51 +0000
Message-ID: <565847.patch.cc4d66b8984d@nixpkgs.nixlore.dev>
In-Reply-To: <565847@nixpkgs.nixlore.dev>
References: <565847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565847/commits/cc4d66b8984d62d0db2b9fa2a8bd8bb64cc129f2
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As part of https://github.com/NixOS/nixpkgs/issues/541820
---
 pkgs/by-name/kx/kxstitch/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/kx/kxstitch/package.nix b/pkgs/by-name/kx/kxstitch/package.nix
index 15d5f03339d4..a99ac9a95050 100644
--- a/pkgs/by-name/kx/kxstitch/package.nix
+++ b/pkgs/by-name/kx/kxstitch/package.nix
@@ -10,7 +10,7 @@
 
 stdenv.mkDerivation {
   pname = "kxstitch";
-  version = "unstable-2025-08-16";
+  version = "2.2.0-unstable-2025-08-16";
 
   src = fetchgit {
     url = "https://invent.kde.org/graphics/kxstitch.git";
