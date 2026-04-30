From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubebuilder: 4.13.1 -> 4.14.0
Date: Thu, 30 Apr 2026 12:45:27 +0000
Message-ID: <515055.patch.6ea69a9cdbb8@nixpkgs.nixlore.dev>
In-Reply-To: <515055@nixpkgs.nixlore.dev>
References: <515055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515055/commits/6ea69a9cdbb8db8dabd459e90a0085443b87f8b9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubebuilder/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ku/kubebuilder/package.nix b/pkgs/by-name/ku/kubebuilder/package.nix
index bf5cfc30e6e4..4cc0ccace804 100644
--- a/pkgs/by-name/ku/kubebuilder/package.nix
+++ b/pkgs/by-name/ku/kubebuilder/package.nix
@@ -12,16 +12,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "kubebuilder";
-  version = "4.13.1";
+  version = "4.14.0";
 
   src = fetchFromGitHub {
     owner = "kubernetes-sigs";
     repo = "kubebuilder";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-WOqrQb2haoEp57OHFo1Y1fon0lJedI/hEYKE4xrIbpM=";
+    hash = "sha256-Ww8pHmbOdxK7ky2rWrPgGrdTUDCub7pxveNe1P3g850=";
   };
 
-  vendorHash = "sha256-1lbf1hXJfhdTu6Gm7dcbJlB3beITxBD83gMltZgg7Pg=";
+  vendorHash = "sha256-nzh/MvkSnyXoSawmaECkwz87qBTluS4FFHEGTrlsOeQ=";
 
   subPackages = [
     "internal/cli/cmd"
