From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] equicord: 2026-11-21 -> 2026-11-30
Date: Tue, 01 Dec 2026 14:18:18 +0000
Message-ID: <596124.patch.8a5f8c393b74@nixpkgs.nixlore.dev>
In-Reply-To: <596124@nixpkgs.nixlore.dev>
References: <596124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596124/commits/8a5f8c393b74e1bceb3ef857ea0b76ae1e57b8ef
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/eq/equicord/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/eq/equicord/package.nix b/pkgs/by-name/eq/equicord/package.nix
index b4064446f04e..5764e337b4e3 100644
--- a/pkgs/by-name/eq/equicord/package.nix
+++ b/pkgs/by-name/eq/equicord/package.nix
@@ -20,13 +20,13 @@ stdenv.mkDerivation (finalAttrs: {
   # the Equicord repository. Dates as tags (and automatic releases) were the compromise
   # we came to with upstream. Please do not change the version schema (e.g., to semver)
   # unless upstream changes the tag schema from dates.
-  version = "2026-11-21";
+  version = "2026-11-30";
 
   src = fetchFromGitHub {
     owner = "Equicord";
     repo = "Equicord";
     tag = finalAttrs.version;
-    hash = "sha256-LD0DdtnKFd8ir1CsASH8ghWaDQot9o18FVUOiuDD7IQ=";
+    hash = "sha256-F9UJwnQ2kKZGDgaIYYpbJyiTdBUzrrnUaQa1nDfzFPc=";
   };
 
   pnpmDeps = fetchPnpmDeps {
