From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cilium-cli: 0.19.6 -> 0.19.7
Date: Tue, 28 Jul 2026 23:21:33 +0000
Message-ID: <546871.patch.5603d31e0a21@nixpkgs.nixlore.dev>
In-Reply-To: <546871@nixpkgs.nixlore.dev>
References: <546871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546871/commits/5603d31e0a21ed57ac4a0e44286f61e9a826b890
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/cilium-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ci/cilium-cli/package.nix b/pkgs/by-name/ci/cilium-cli/package.nix
index 727f3a838167..dfec733ab559 100644
--- a/pkgs/by-name/ci/cilium-cli/package.nix
+++ b/pkgs/by-name/ci/cilium-cli/package.nix
@@ -11,13 +11,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "cilium-cli";
-  version = "0.19.6";
+  version = "0.19.7";
 
   src = fetchFromGitHub {
     owner = "cilium";
     repo = "cilium-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2Yj0CvhF848oeLTnonk+ItBkNqN+RZekCQjcfr6ZYUM=";
+    hash = "sha256-FqlG9X3vjJY2DBR6TmrSoxzYM0dBVRE8saONE+4ur6c=";
   };
 
   nativeBuildInputs = [ installShellFiles ];
