From: "Sam" <30577766+Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] sentry-cli: fix formatting
Date: Fri, 17 Oct 2025 04:29:54 +0000
Message-ID: <452812.patch.0ff315567c27@nixpkgs.nixlore.dev>
In-Reply-To: <452812@nixpkgs.nixlore.dev>
References: <452812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452812/commits/0ff315567c2703895e28b3a8c2a5bb931cc9b2f5
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/sentry-cli/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/se/sentry-cli/package.nix b/pkgs/by-name/se/sentry-cli/package.nix
index 084115cfe1a4..e6e44db0eca4 100644
--- a/pkgs/by-name/se/sentry-cli/package.nix
+++ b/pkgs/by-name/se/sentry-cli/package.nix
@@ -35,9 +35,10 @@ rustPlatform.buildRustPackage rec {
   nativeBuildInputs = [
     installShellFiles
     pkg-config
-  ] ++ (lib.optionals stdenv.hostPlatform.isDarwin [
-      swift
-      swiftpm
+  ]
+  ++ (lib.optionals stdenv.hostPlatform.isDarwin [
+    swift
+    swiftpm
   ]);
 
   # By default including `swiftpm` in `nativeBuildInputs` will take over `buildPhase`
