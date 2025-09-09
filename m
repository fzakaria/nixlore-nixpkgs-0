From: "Baitinq" <manuelpalenzuelamerino@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Rename
Date: Tue, 09 Sep 2025 22:03:06 +0000
Message-ID: <441599.patch.c5a44f568b26@nixpkgs.nixlore.dev>
In-Reply-To: <441599@nixpkgs.nixlore.dev>
References: <441599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441599/commits/c5a44f568b26ebc03e52abcdda06b61b8cbc998f
X-GitHub-Login: Baitinq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fb4de29e0339..914aafc63eee 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -316,7 +316,7 @@ with pkgs;
   buildFHSEnvChroot = callPackage ../build-support/build-fhsenv-chroot { }; # Deprecated; use buildFHSEnv/buildFHSEnvBubblewrap
   buildFHSEnvBubblewrap = callPackage ../build-support/build-fhsenv-bubblewrap { };
 
-  bunBaseline = pkgs.bun.passthru.baseline;
+  bun-baseline = pkgs.bun.passthru.baseline;
 
   cameractrls-gtk4 = cameractrls.override { withGtk = 4; };
 
