From: "Rishab Garg" <me@rishab-garg.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] airdrop-cli: 0-unstable-2024-04-13 -> 0-unstable-2025-07-14
Date: Wed, 24 Sep 2025 04:53:40 +0000
Message-ID: <445704.patch.60e6f5d16f91@nixpkgs.nixlore.dev>
In-Reply-To: <445704@nixpkgs.nixlore.dev>
References: <445704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445704/commits/60e6f5d16f91b67519a0a58c53a3272be1d03d51
X-GitHub-Login: RisGar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ai/airdrop-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ai/airdrop-cli/package.nix b/pkgs/by-name/ai/airdrop-cli/package.nix
index 805fd28bcbbd..0b60f966e5d6 100644
--- a/pkgs/by-name/ai/airdrop-cli/package.nix
+++ b/pkgs/by-name/ai/airdrop-cli/package.nix
@@ -9,13 +9,13 @@
 # Doesn't build without using the same stdenv (and Clang) to build swift
 swiftPackages.stdenv.mkDerivation {
   pname = "airdrop-cli";
-  version = "0-unstable-2024-04-13";
+  version = "0-unstable-2025-07-14";
 
   src = fetchFromGitHub {
     owner = "vldmrkl";
     repo = "airdrop-cli";
-    rev = "dcdd570c3af3aae509ba7ad9fb26782b427f3a1a";
-    hash = "sha256-7gKKeedRayf27XrOhntu41AMXgxc7fqJRE8Jhbihh3o=";
+    rev = "8bb7d64c9f9ce1166405aa5b9a11f00dcc466ea0";
+    hash = "sha256-aaczNVDJhkzeaSBXP+HmgHGZWVztggwv3OtTBAFCFvk=";
   };
 
   nativeBuildInputs = [
