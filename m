From: "Aidan Denlinger" <47428697+aidandenlinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nh-unwrapped: use system `zstd`
Date: Tue, 27 Oct 2026 23:26:34 +0000
Message-ID: <579846.patch.3a837afd22d3@nixpkgs.nixlore.dev>
In-Reply-To: <579846@nixpkgs.nixlore.dev>
References: <579846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579846/commits/3a837afd22d35f0c5e6fef5a80f977400e5a8ef3
X-GitHub-Login: aidandenlinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nh/nh-unwrapped/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/nh/nh-unwrapped/package.nix b/pkgs/by-name/nh/nh-unwrapped/package.nix
index 66ff9b3349cb..14ba944d2390 100644
--- a/pkgs/by-name/nh/nh-unwrapped/package.nix
+++ b/pkgs/by-name/nh/nh-unwrapped/package.nix
@@ -6,6 +6,7 @@
   pkg-config,
   aws-lc,
   sqlite,
+  zstd,
   fetchFromGitHub,
   nix-update-script,
   buildPackages,
@@ -40,6 +41,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs = [
     aws-lc
     sqlite
+    zstd
   ];
 
   # pkgs.sudo is not available on the Darwin platform, and thus breaks build
