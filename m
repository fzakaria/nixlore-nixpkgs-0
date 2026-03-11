From: "Charlotte Hartmann Paludo" <git@charlotteharludo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] envoy-bin: 1.34.10 -> 1.34.13
Date: Wed, 11 Mar 2026 15:20:29 +0000
Message-ID: <498906.patch.f9c0117eefe6@nixpkgs.nixlore.dev>
In-Reply-To: <498906@nixpkgs.nixlore.dev>
References: <498906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498906/commits/f9c0117eefe6dd3cb6d54e702b3298bb03ea1a93
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/envoyproxy/envoy/releases/tag/v1.34.13
Fixes: CVE-2026-26308
Fixes: CVE-2026-26310
Fixes: CVE-2026-26309
Fixes: CVE-2026-26311
---
 pkgs/by-name/en/envoy-bin/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/en/envoy-bin/package.nix b/pkgs/by-name/en/envoy-bin/package.nix
index b3dc28a4c90a..f6fab62558e6 100644
--- a/pkgs/by-name/en/envoy-bin/package.nix
+++ b/pkgs/by-name/en/envoy-bin/package.nix
@@ -8,7 +8,7 @@
   versionCheckHook,
 }:
 let
-  version = "1.34.10";
+  version = "1.34.13";
   inherit (stdenv.hostPlatform) system;
   throwSystem = throw "envoy-bin is not available for ${system}.";
 
@@ -21,8 +21,8 @@ let
 
   hash =
     {
-      aarch64-linux = "sha256-YhScxKWQxjZDiefW2TF5duFUEl7V01XuKpTnnQYuUYM=";
-      x86_64-linux = "sha256-zPNYT1PvHno+Va5VDURimcwdRl+kpLc2DbTqefk70yM=";
+      aarch64-linux = "sha256-GqBYjEm3aQkX84UNHys9mCtpFWEBeWqTDvLkcbYLUY0=";
+      x86_64-linux = "sha256-DfuKl/aW+deCWGfaVwbnwvNmESvTItlIP0b9zy6wMOg=";
     }
     .${system} or throwSystem;
 in
