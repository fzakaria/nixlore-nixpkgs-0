From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] check-meta: init cmakeConfigModules
Date: Mon, 05 Oct 2026 16:28:38 +0000
Message-ID: <570565.patch.5f9bac1cf855@nixpkgs.nixlore.dev>
In-Reply-To: <570565@nixpkgs.nixlore.dev>
References: <570565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570565/commits/5f9bac1cf8553d0237741972b91f91b318ae398e
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pkgConfigModules already exists and is used, adding feature parity

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/stdenv/generic/check-meta.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 8069e1b35904..dfb37e866170 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -282,6 +282,7 @@ let
       teams = listOf attrs; # TODO similar to maintainers, use a teams type
       priority = int;
       pkgConfigModules = listOf str;
+      cmakeConfigModules = listOf str;
       inherit platforms;
       hydraPlatforms = listOf str;
       # Automatically turns into meta.problems.broken, see ./problems.nix
