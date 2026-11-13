From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] hal-hardware-analyzer: add perl to nativeBuildInputs
Date: Fri, 13 Nov 2026 06:47:46 +0000
Message-ID: <587534.patch.7ae72574ff4e@nixpkgs.nixlore.dev>
In-Reply-To: <587534@nixpkgs.nixlore.dev>
References: <587534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587534/commits/7ae72574ff4e7fe0039a7402b0a3c05dd0f15d7c
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hal-hardware-analyzer/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ha/hal-hardware-analyzer/package.nix b/pkgs/by-name/ha/hal-hardware-analyzer/package.nix
index 89bdf10118a6..1e362af83555 100644
--- a/pkgs/by-name/ha/hal-hardware-analyzer/package.nix
+++ b/pkgs/by-name/ha/hal-hardware-analyzer/package.nix
@@ -9,6 +9,7 @@
   llvmPackages,
   ninja,
   nlohmann_json,
+  perl,
   pkg-config,
   python3Packages,
   libsForQt5,
@@ -43,6 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     ninja
+    perl
     pkg-config
     libsForQt5.wrapQtAppsHook
   ];
