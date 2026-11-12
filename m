From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] devin-cli: 3000.11.234 -> 3000.12.57
Date: Thu, 12 Nov 2026 23:03:56 +0000
Message-ID: <587417.patch.6205ee0f7e63@nixpkgs.nixlore.dev>
In-Reply-To: <587417@nixpkgs.nixlore.dev>
References: <587417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587417/commits/6205ee0f7e6305acbe69e13bfeefc4789475ecee
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/devin-cli/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/de/devin-cli/package.nix b/pkgs/by-name/de/devin-cli/package.nix
index c7070b641c26..7689886048e0 100644
--- a/pkgs/by-name/de/devin-cli/package.nix
+++ b/pkgs/by-name/de/devin-cli/package.nix
@@ -7,24 +7,24 @@
 }:
 
 let
-  version = "3000.11.234";
+  version = "3000.12.57";
 
   throwSystem = throw "Unsupported system: ${stdenvNoCC.hostPlatform.system}";
 
   srcs = {
     x86_64-linux = fetchurl {
       url = "https://static.devin.ai/cli/${version}/devin-${version}-x86_64-unknown-linux.tar.gz";
-      hash = "sha256-IBNwzd0pJClOPKa0b9js5JtXY5U7ZEod2CP85UkMtBo=";
+      hash = "sha256-CUZ4TviG1xboKoAm92kzvwpuTwqASiNyK7YgR+jAfUo=";
     };
 
     aarch64-linux = fetchurl {
       url = "https://static.devin.ai/cli/${version}/devin-${version}-aarch64-unknown-linux.tar.gz";
-      hash = "sha256-Q4yn+CgLPvB0evxAboJ9nhghVgACd6FmA1isT70EFW4=";
+      hash = "sha256-4PA84mPjCUASJUf3PhxX1PFjORVT/TfGyFazZkY9dm8=";
     };
 
     aarch64-darwin = fetchurl {
       url = "https://static.devin.ai/cli/${version}/devin-${version}-aarch64-apple-darwin.tar.gz";
-      hash = "sha256-NfF6IeU6SUNeQvuWJ3MXJqqO9/pj5cPZ1D0MxcpD7a8=";
+      hash = "sha256-wOx/VY8lqeaxF3Q70GeB4aJMeNhVJyepU5YB3pSRLxI=";
     };
   };
 in
