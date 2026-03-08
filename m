From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libsidplayfp: Ignore alpha & RC releases
Date: Sun, 08 Mar 2026 12:08:19 +0000
Message-ID: <497883.patch.c5316ddd3490@nixpkgs.nixlore.dev>
In-Reply-To: <497883@nixpkgs.nixlore.dev>
References: <497883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497883/commits/c5316ddd349038c970c729a4ffcbc81a53448d40
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libsidplayfp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libsidplayfp/package.nix b/pkgs/by-name/li/libsidplayfp/package.nix
index b6543cf9ea56..4d3bec4e0db7 100644
--- a/pkgs/by-name/li/libsidplayfp/package.nix
+++ b/pkgs/by-name/li/libsidplayfp/package.nix
@@ -93,7 +93,7 @@ stdenv.mkDerivation (finalAttrs: {
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
     updateScript = gitUpdater {
       rev-prefix = "v";
-      ignoredVersions = "rc$";
+      ignoredVersions = "(a|rc)";
     };
   };
 
