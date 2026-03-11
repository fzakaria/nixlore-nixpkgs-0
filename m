From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] moonlight: add isabelroses as maintainer
Date: Wed, 11 Mar 2026 23:21:37 +0000
Message-ID: <499082.patch.dfc38b458b0c@nixpkgs.nixlore.dev>
In-Reply-To: <499082@nixpkgs.nixlore.dev>
References: <499082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499082/commits/dfc38b458b0c04aca6aa485b195343a842c10336
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 583bca6c2f356790aa92cb398562b821774c69e6)
---
 pkgs/by-name/mo/moonlight/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/mo/moonlight/package.nix b/pkgs/by-name/mo/moonlight/package.nix
index 623101663027..83162746b2ed 100644
--- a/pkgs/by-name/mo/moonlight/package.nix
+++ b/pkgs/by-name/mo/moonlight/package.nix
@@ -83,6 +83,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       ilys
       FlameFlag
+      isabelroses
     ];
   };
 })
