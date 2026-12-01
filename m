From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kube-bench: 0.16.0 -> 0.17.0
Date: Tue, 01 Dec 2026 01:54:45 +0000
Message-ID: <595902.patch.a32bfdebed18@nixpkgs.nixlore.dev>
In-Reply-To: <595902@nixpkgs.nixlore.dev>
References: <595902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595902/commits/a32bfdebed1816671aa6d03ccb62c8bf28f70578
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kube-bench/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ku/kube-bench/package.nix b/pkgs/by-name/ku/kube-bench/package.nix
index 20d1876694e1..6872f53aa0f6 100644
--- a/pkgs/by-name/ku/kube-bench/package.nix
+++ b/pkgs/by-name/ku/kube-bench/package.nix
@@ -10,7 +10,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "kube-bench";
-  version = "0.16.0";
+  version = "0.17.0";
 
   __darwinAllowLocalNetworking = true; # required for tests
 
@@ -18,10 +18,10 @@ buildGoModule (finalAttrs: {
     owner = "aquasecurity";
     repo = "kube-bench";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-k/OGcKYNmNljzMTZ8x+PdCa/Dow0ywPTIj6uq+QRUe4=";
+    hash = "sha256-iNLp1o/ubrQsvfoGhbtJfuqNGre2v/u+TpX0rIYNpgo=";
   };
 
-  vendorHash = "sha256-+rjtQ0Fe9tHVn3O2RKXqvsERYVlwRdRMczEihIHI0Fw=";
+  vendorHash = "sha256-Cgz6GP5atrHulAUJf9iSkD2NMFz5NuvaEnbRGli5JMU=";
 
   nativeBuildInputs = [ installShellFiles ];
 
