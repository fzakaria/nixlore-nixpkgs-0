From: "Josh Holland" <josh@inv.alid.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ringing-lib: enable strictDeps
Date: Tue, 13 Jan 2026 12:00:32 +0000
Message-ID: <479650.patch.f7a288307c0f@nixpkgs.nixlore.dev>
In-Reply-To: <479650@nixpkgs.nixlore.dev>
References: <479650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479650/commits/f7a288307c0f6e90b2b69c383d447c84d33773f1
X-GitHub-Login: jshholland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/ringing-lib/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ri/ringing-lib/package.nix b/pkgs/by-name/ri/ringing-lib/package.nix
index 02eb201518d3..1c188309ff99 100644
--- a/pkgs/by-name/ri/ringing-lib/package.nix
+++ b/pkgs/by-name/ri/ringing-lib/package.nix
@@ -31,6 +31,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
+  strictDeps = true;
+
   passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
   meta = {
     description = "Library of C++ classes and utilities for change ringing";
