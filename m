From: "Ryan Hendrickson" <ryan.hendrickson@alum.mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix: add passthru.nix-cli
Date: Sun, 21 Dec 2025 13:09:03 +0000
Message-ID: <472953.patch.2d4e5c7d425e@nixpkgs.nixlore.dev>
In-Reply-To: <472953@nixpkgs.nixlore.dev>
References: <472953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472953/commits/2d4e5c7d425eae4e9214d72d0014e420c6239894
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e5f5d9f51b71b645ab6cd69ed03744859e981873)
---
 .../package-management/nix/modular/packaging/everything.nix      | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/package-management/nix/modular/packaging/everything.nix b/pkgs/tools/package-management/nix/modular/packaging/everything.nix
index 19d8260532cc..d1b9134c4450 100644
--- a/pkgs/tools/package-management/nix/modular/packaging/everything.nix
+++ b/pkgs/tools/package-management/nix/modular/packaging/everything.nix
@@ -182,6 +182,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     inherit (nix-cli) version;
+    inherit nix-cli;
     src = patchedSrc;
 
     /**
