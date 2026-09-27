From: "MithicSpirit" <rpc01234@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xwayland-satellite: add mithicspirit as maintainer
Date: Sun, 27 Sep 2026 08:02:38 +0000
Message-ID: <567364.patch.753b7b31cd87@nixpkgs.nixlore.dev>
In-Reply-To: <567364@nixpkgs.nixlore.dev>
References: <567364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567364/commits/753b7b31cd878e5c6900a8e8e28b4abd1e1e39d1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9bafacb7b2ff8c77a120e1ab434eb16f12c63879)
---
 pkgs/by-name/xw/xwayland-satellite/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/xw/xwayland-satellite/package.nix b/pkgs/by-name/xw/xwayland-satellite/package.nix
index 55440713e509..54576ee4f431 100644
--- a/pkgs/by-name/xw/xwayland-satellite/package.nix
+++ b/pkgs/by-name/xw/xwayland-satellite/package.nix
@@ -78,6 +78,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       if-loop69420
       sodiboo
       getchoo
+      mithicspirit
     ];
     mainProgram = "xwayland-satellite";
     platforms = lib.platforms.linux;
