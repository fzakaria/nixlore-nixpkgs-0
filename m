From: "Lee Bousfield" <ljbousfield@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] hyprutils: Enable separateDebugInfo
Date: Thu, 02 Jul 2026 20:24:47 +0000
Message-ID: <537928.patch.d9f42f4ff5e8@nixpkgs.nixlore.dev>
In-Reply-To: <537928@nixpkgs.nixlore.dev>
References: <537928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537928/commits/d9f42f4ff5e8d0666adbc6eff64cd53650fdd9c2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8df445308194ca6a3a978709184df030cbb41474)
---
 pkgs/by-name/hy/hyprutils/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/hy/hyprutils/package.nix b/pkgs/by-name/hy/hyprutils/package.nix
index 99329345a7b8..f3556668cf4b 100644
--- a/pkgs/by-name/hy/hyprutils/package.nix
+++ b/pkgs/by-name/hy/hyprutils/package.nix
@@ -34,6 +34,7 @@ gcc15Stdenv.mkDerivation (finalAttrs: {
   ];
 
   cmakeBuildType = "RelWithDebInfo";
+  separateDebugInfo = true;
 
   passthru.updateScript = nix-update-script { };
 
