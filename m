From: "Yi-Jyun Pan" <me@pan93.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubebuilder: 4.10.1 -> 4.13.0
Date: Thu, 05 Mar 2026 03:45:32 +0000
Message-ID: <496771.patch.2d1ab5e2f5b0@nixpkgs.nixlore.dev>
In-Reply-To: <496771@nixpkgs.nixlore.dev>
References: <496771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496771/commits/2d1ab5e2f5b0195fc7d5bbead6cbbb37d18f41c0
X-GitHub-Login: pan93412
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubebuilder/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ku/kubebuilder/package.nix b/pkgs/by-name/ku/kubebuilder/package.nix
index 5378578a23ed..29617cff9ccd 100644
--- a/pkgs/by-name/ku/kubebuilder/package.nix
+++ b/pkgs/by-name/ku/kubebuilder/package.nix
@@ -13,19 +13,18 @@
 
 buildGoModule (finalAttrs: {
   pname = "kubebuilder";
-  version = "4.10.1";
+  version = "4.13.0";
 
   src = fetchFromGitHub {
     owner = "kubernetes-sigs";
     repo = "kubebuilder";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-GAHuaUVtdLvyWNeOxu46+IOw2Mf42z3yUjZNiyeE1xs=";
+    hash = "sha256-8rdi9jP4kRJCNOSzjDqD3MOccOq5/TXz6xubzilISco=";
   };
 
-  vendorHash = "sha256-NsD2yt73+uRitegezTWwBhF0iMCQ8XhDf6WM/j7kT0o=";
+  vendorHash = "sha256-RcEFvXJze3rkaBbPjwYaZiEDqS2Ox6gug7A2HyO3Y8g=";
 
   subPackages = [
-    "cmd"
     "."
   ];
 
