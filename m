From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] natscli: 0.5.1 -> 0.5.2
Date: Wed, 18 Nov 2026 14:56:39 +0000
Message-ID: <589946.patch.e55565e993c6@nixpkgs.nixlore.dev>
In-Reply-To: <589946@nixpkgs.nixlore.dev>
References: <589946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589946/commits/e55565e993c6dfadc0b233a880dff562f1e871c0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/natscli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/na/natscli/package.nix b/pkgs/by-name/na/natscli/package.nix
index d7359f4ba19e..44de040262ea 100644
--- a/pkgs/by-name/na/natscli/package.nix
+++ b/pkgs/by-name/na/natscli/package.nix
@@ -7,17 +7,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "natscli";
-  version = "0.5.1";
+  version = "0.5.2";
 
   src = fetchFromGitHub {
     owner = "nats-io";
     repo = "natscli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DQqCux+kKIgLGhEiViYqRBaoEs1R4082i7AU0ecyLgM=";
+    hash = "sha256-MPclfyvazaI/D+GiCUKI1EELJ3+RLwtv6QUPFOXe7+A=";
   };
 
   proxyVendor = true;
-  vendorHash = "sha256-mnOPjXTUD45hcwdczSWyrsm2fiXP+enHZrN1VP9amuw=";
+  vendorHash = "sha256-3l0xT60mkdQxJdR0r3GTlCaXb6jI1+ZTAfx7GyVKyF0=";
 
   subPackages = [ "nats" ];
 
