From: "Christoph Jabs" <christoph.jabs@helsinki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 019/100] cargo-semver-checks: remove unecessary skipped tests
Date: Wed, 11 Mar 2026 10:07:46 +0000
Message-ID: <498793.patch.2d5014acc3b1@nixpkgs.nixlore.dev>
In-Reply-To: <498793@nixpkgs.nixlore.dev>
References: <498793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498793/commits/2d5014acc3b14b31123a611cece933cc6099e668
X-GitHub-Login: ProHaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-semver-checks/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-semver-checks/package.nix b/pkgs/by-name/ca/cargo-semver-checks/package.nix
index 0f624fa9ebea..afac41b6a5c1 100644
--- a/pkgs/by-name/ca/cargo-semver-checks/package.nix
+++ b/pkgs/by-name/ca/cargo-semver-checks/package.nix
@@ -34,8 +34,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # requires internet access
     "--skip=detects_target_dependencies"
     "--skip=query::tests_lints::feature_missing"
-    # platform specific tests
-    "--skip=target_feature"
   ];
 
   preCheck = ''
