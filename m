From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rebuilderd: use system aws-lc
Date: Sun, 08 Nov 2026 12:10:33 +0000
Message-ID: <584919.patch.92a9002ac370@nixpkgs.nixlore.dev>
In-Reply-To: <584919@nixpkgs.nixlore.dev>
References: <584919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584919/commits/92a9002ac370fb6710c02ec4283863ec826c8426
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 pkgs/by-name/re/rebuilderd/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/re/rebuilderd/package.nix b/pkgs/by-name/re/rebuilderd/package.nix
index 111c9fc87332..c5e06ef91f25 100644
--- a/pkgs/by-name/re/rebuilderd/package.nix
+++ b/pkgs/by-name/re/rebuilderd/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  aws-lc,
   rustPlatform,
   fetchFromGitHub,
   pkg-config,
@@ -50,6 +51,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
+    aws-lc
     bzip2
     openssl
     shared-mime-info
