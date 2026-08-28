From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cilium-cli: 0.19.7 -> 0.20.3
Date: Fri, 28 Aug 2026 13:38:19 +0000
Message-ID: <557384.patch.970caee1ad22@nixpkgs.nixlore.dev>
In-Reply-To: <557384@nixpkgs.nixlore.dev>
References: <557384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557384/commits/970caee1ad2215858ef7f84fac8087ce38e723fb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/cilium-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ci/cilium-cli/package.nix b/pkgs/by-name/ci/cilium-cli/package.nix
index dfec733ab559..6aa6c2b31b3c 100644
--- a/pkgs/by-name/ci/cilium-cli/package.nix
+++ b/pkgs/by-name/ci/cilium-cli/package.nix
@@ -11,13 +11,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "cilium-cli";
-  version = "0.19.7";
+  version = "0.20.3";
 
   src = fetchFromGitHub {
     owner = "cilium";
     repo = "cilium-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FqlG9X3vjJY2DBR6TmrSoxzYM0dBVRE8saONE+4ur6c=";
+    hash = "sha256-xFAJphB+i3j0mj8YL9FWefFn+q+UMjM4UH5ekuhlviQ=";
   };
 
   nativeBuildInputs = [ installShellFiles ];
