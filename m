From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] isa-l: mark unbroken for i686-linux
Date: Mon, 29 Jun 2026 13:20:30 +0000
Message-ID: <536654.patch.a74c47e5d1cd@nixpkgs.nixlore.dev>
In-Reply-To: <536654@nixpkgs.nixlore.dev>
References: <536654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536654/commits/a74c47e5d1cdbcf8e0a3be7ed83ce567bf497ff1
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isa-l/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/is/isa-l/package.nix b/pkgs/by-name/is/isa-l/package.nix
index ae3af26a13b4..6aa81650728e 100644
--- a/pkgs/by-name/is/isa-l/package.nix
+++ b/pkgs/by-name/is/isa-l/package.nix
@@ -96,9 +96,5 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/intel/isa-l/releases/tag/v${finalAttrs.version}";
     maintainers = with lib.maintainers; [ jbedo ];
     platforms = lib.platforms.all;
-    badPlatforms = [
-      # https://github.com/intel/isa-l/issues/188
-      "i686-linux"
-    ];
   };
 })
