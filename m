From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systrayhelper: fix invalid unstable version scheme
Date: Tue, 25 Aug 2026 13:02:41 +0000
Message-ID: <556399.patch.f85ca2879f0d@nixpkgs.nixlore.dev>
In-Reply-To: <556399@nixpkgs.nixlore.dev>
References: <556399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556399/commits/f85ca2879f0db6dae1469bc06167f5a326c20ade
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As part of https://github.com/NixOS/nixpkgs/issues/541820
---
 pkgs/by-name/sy/systrayhelper/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sy/systrayhelper/package.nix b/pkgs/by-name/sy/systrayhelper/package.nix
index d7e4568e20da..cc965a16ae7b 100644
--- a/pkgs/by-name/sy/systrayhelper/package.nix
+++ b/pkgs/by-name/sy/systrayhelper/package.nix
@@ -8,7 +8,7 @@
 
 buildGoModule rec {
   pname = "systrayhelper";
-  version = "unstable-2021-05-20";
+  version = "0.0.5-unstable-2021-05-20";
   rev = "da47887f050cf0f22d9348cb4493df9ffda2a229";
 
   src = fetchFromGitHub {
