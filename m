From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] httptoolkit: bump electron pin to electron_43
Date: Fri, 30 Oct 2026 22:57:58 +0000
Message-ID: <581174.patch.749873687f87@nixpkgs.nixlore.dev>
In-Reply-To: <581174@nixpkgs.nixlore.dev>
References: <581174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581174/commits/749873687f872370e9bc208251de728cb8ca15ab
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit aa35c0b5776b77dc77d8da2dcca5cd3ae3d6a1f7)
---
 pkgs/by-name/ht/httptoolkit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ht/httptoolkit/package.nix b/pkgs/by-name/ht/httptoolkit/package.nix
index b5e50f681ea5..72e826e8a213 100644
--- a/pkgs/by-name/ht/httptoolkit/package.nix
+++ b/pkgs/by-name/ht/httptoolkit/package.nix
@@ -10,12 +10,12 @@
   makeWrapper,
   xcbuild,
 
-  electron_42,
+  electron_43,
   httptoolkit-server,
 }:
 
 let
-  electron = electron_42;
+  electron = electron_43;
 in
 buildNpmPackage (finalAttrs: {
   pname = "httptoolkit";
