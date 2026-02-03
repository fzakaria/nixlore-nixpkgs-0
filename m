From: "Jackaed" <ed.andy.jackson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zluda: 6-preview.45 -> 6-preview.55
Date: Tue, 03 Feb 2026 17:06:55 +0000
Message-ID: <486610.patch.a3dfae7c0aeb@nixpkgs.nixlore.dev>
In-Reply-To: <486610@nixpkgs.nixlore.dev>
References: <486610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486610/commits/a3dfae7c0aeb398ebc08fa5246250b6b530659d6
X-GitHub-Login: Jackaed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds a git LFS pull to ZLUDA's fetchFromGitHub statement and version
bumps to the latest preview.

Fixes #481739.
---
 pkgs/by-name/zl/zluda/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zl/zluda/package.nix b/pkgs/by-name/zl/zluda/package.nix
index e8810be5aeed..6df37d213903 100644
--- a/pkgs/by-name/zl/zluda/package.nix
+++ b/pkgs/by-name/zl/zluda/package.nix
@@ -16,14 +16,15 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "zluda";
-  version = "6-preview.45";
+  version = "6-preview.55";
 
   src = fetchFromGitHub {
     owner = "vosen";
     repo = "ZLUDA";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-796OuIM5a0saE0v1QHHAGRjUPT+YAIfUuEtAruMn8Mk=";
+    hash = "sha256-yhWEzoDjNk1GefSqOVwowNky36ahmH/gTMdq1YTOhfE=";
     fetchSubmodules = true;
+    fetchLFS = true;
   };
 
   buildInputs = [
