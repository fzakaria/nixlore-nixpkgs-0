From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] cosmic-bg: cosmic-wallpapers -> cosmic-theme-bundles
Date: Thu, 10 Dec 2026 18:19:48 +0000
Message-ID: <600449.patch.98778ba66847@nixpkgs.nixlore.dev>
In-Reply-To: <600449@nixpkgs.nixlore.dev>
References: <600449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600449/commits/98778ba66847456b39ec891f628c76843ba20551
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210181948.5451V4emwplgbl2BcWE2LiQSCKvIf7gXrn3pR5_cRS4@z>

---
 pkgs/by-name/co/cosmic-bg/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-bg/package.nix b/pkgs/by-name/co/cosmic-bg/package.nix
index f868cc33ee24..206259bfbf34 100644
--- a/pkgs/by-name/co/cosmic-bg/package.nix
+++ b/pkgs/by-name/co/cosmic-bg/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   rustPlatform,
-  cosmic-wallpapers,
+  cosmic-theme-bundles,
   libcosmicAppHook,
   just,
   nasm,
@@ -27,7 +27,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   postPatch = ''
     substituteInPlace config/src/lib.rs data/v1/all \
       --replace-fail '/usr/share/backgrounds/cosmic/system76-cosmic-dark.png' \
-      "${cosmic-wallpapers}/share/backgrounds/cosmic/system76-cosmic-dark.png"
+      "${cosmic-theme-bundles}/share/backgrounds/cosmic/system76-cosmic-dark.png"
   '';
 
   cargoHash = "sha256-ZMuBFfNzzj4Tr+MBxQ+mBU0VGi3NdJ+o2RlmW3yrGXo=";
