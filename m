From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] routedns: 1.0.4 -> 1.0.8
Date: Thu, 10 Dec 2026 14:55:05 +0000
Message-ID: <600366.patch.133c3e133c0b@nixpkgs.nixlore.dev>
In-Reply-To: <600366@nixpkgs.nixlore.dev>
References: <600366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600366/commits/133c3e133c0b1399c79089a7bf4c7e3dce966466
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210145505.n5JDv9f24yofxcfGQfW-zYFiE9Ujd6iteTbUtiGcb6k@z>

---
 pkgs/by-name/ro/routedns/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ro/routedns/package.nix b/pkgs/by-name/ro/routedns/package.nix
index a236892550b2..2679205404e9 100644
--- a/pkgs/by-name/ro/routedns/package.nix
+++ b/pkgs/by-name/ro/routedns/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "routedns";
-  version = "1.0.4";
+  version = "1.0.8";
 
   src = fetchFromGitHub {
     owner = "folbricht";
     repo = "routedns";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-Mx7qbGp1K7ErStlivD+/24qU7QLNk52QJdmQvUQo7Gw=";
+    hash = "sha256-PWfbSZxmuMh/GHbbvJWzLNfGuhbsvY6QtMbjqMs0dIc=";
   };
 
-  vendorHash = "sha256-8yMzPHU/Xmx+fVmTTFx+A70UT9KnfOUYUMIZ570Elyg=";
+  vendorHash = "sha256-9PDztN2uXQ8rPC8dEAk5CWirdlvhxi6wzr0dE6mtEcc=";
 
   subPackages = [ "./cmd/routedns" ];
 
