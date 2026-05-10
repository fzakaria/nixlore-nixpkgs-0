From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] istioctl: 1.28.3 -> 1.28.6
Date: Sun, 10 May 2026 13:57:27 +0000
Message-ID: <518708.patch.3861cea0534b@nixpkgs.nixlore.dev>
In-Reply-To: <518708@nixpkgs.nixlore.dev>
References: <518708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518708/commits/3861cea0534b8e081d0da60672ef84bd9e2cfb25
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/istio/istio/releases/tag/1.28.6

diff: https://github.com/istio/istio/compare/1.28.3...1.28.6
---
 pkgs/by-name/is/istioctl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/is/istioctl/package.nix b/pkgs/by-name/is/istioctl/package.nix
index 3a91029a22eb..767c8c018596 100644
--- a/pkgs/by-name/is/istioctl/package.nix
+++ b/pkgs/by-name/is/istioctl/package.nix
@@ -7,15 +7,15 @@
 
 buildGoModule rec {
   pname = "istioctl";
-  version = "1.28.3";
+  version = "1.28.6";
 
   src = fetchFromGitHub {
     owner = "istio";
     repo = "istio";
     rev = version;
-    hash = "sha256-V8yG0Dj2/KevTiG9C68SlkLzo5xkblxMYhsZOq1ucgc=";
+    hash = "sha256-f+JuqJ8BtnAtGSsJu7zqWgrRNwekRf/LMr9jPM9BGLg=";
   };
-  vendorHash = "sha256-QcPtQV3sO+B2NtxJvOi5x5hlAI1ace4LqWO84fAovGw=";
+  vendorHash = "sha256-Pi9z3Ax4SL73iNsOlA+3SKYg8RwghErhlPRjyV9Gidc=";
 
   nativeBuildInputs = [ installShellFiles ];
 
