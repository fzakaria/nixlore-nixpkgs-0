From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] cloudcompare: modernize package
Date: Sun, 23 Aug 2026 10:20:05 +0000
Message-ID: <555707.patch.e6bb426ee84c@nixpkgs.nixlore.dev>
In-Reply-To: <555707@nixpkgs.nixlore.dev>
References: <555707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555707/commits/e6bb426ee84c19353a73d37a042dd178c8602b3d
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cloudcompare/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/cl/cloudcompare/package.nix b/pkgs/by-name/cl/cloudcompare/package.nix
index cd8c5903fc3c..49765a469ade 100644
--- a/pkgs/by-name/cl/cloudcompare/package.nix
+++ b/pkgs/by-name/cl/cloudcompare/package.nix
@@ -28,6 +28,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "cloudcompare";
   version = "2.13.2-unstable-2026-08-21";
 
+  scriptDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "CloudCompare";
     repo = "CloudCompare";
