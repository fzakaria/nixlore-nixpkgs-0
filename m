From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubectl-ktop: 0.5.3 -> 0.7.2
Date: Wed, 18 Nov 2026 05:18:38 +0000
Message-ID: <589758.patch.f549b7ed635c@nixpkgs.nixlore.dev>
In-Reply-To: <589758@nixpkgs.nixlore.dev>
References: <589758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589758/commits/f549b7ed635c5434859b4fefface4c3af36cfeaa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubectl-ktop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ku/kubectl-ktop/package.nix b/pkgs/by-name/ku/kubectl-ktop/package.nix
index d1436a924e17..e7bdbf85bc9a 100644
--- a/pkgs/by-name/ku/kubectl-ktop/package.nix
+++ b/pkgs/by-name/ku/kubectl-ktop/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "kubectl-ktop";
-  version = "0.5.3";
+  version = "0.7.2";
 
   src = fetchFromGitHub {
     owner = "vladimirvivien";
     repo = "ktop";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CUMQsgXhypSSR1MC7hJtkZgRcM2/x6jsPVudIvRy9qM=";
+    hash = "sha256-8y+E5FjBJES+h8uAA63lk3bHh+wGyAoeoZPlmDoo088=";
   };
 
-  vendorHash = "sha256-kSDbQFiZ8XMKyW7aYKe1s0pq038YC+RORCtMXFI+knA=";
+  vendorHash = "sha256-xJm8XCShiPPPPguU89bmpjmYGuRlegcvtV178Vi77i0=";
 
   excludedPackages = [ ".ci" ];
 
