From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tests.fetchFromGitHub: add simple-tag
Date: Wed, 24 Dec 2025 23:57:14 +0000
Message-ID: <473958.patch.52858a24c69a@nixpkgs.nixlore.dev>
In-Reply-To: <473958@nixpkgs.nixlore.dev>
References: <473958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473958/commits/52858a24c69a8969f88f123248c810b219175a5a
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchgithub/tests.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/build-support/fetchgithub/tests.nix b/pkgs/build-support/fetchgithub/tests.nix
index 3274fad406d3..df24cfc44380 100644
--- a/pkgs/build-support/fetchgithub/tests.nix
+++ b/pkgs/build-support/fetchgithub/tests.nix
@@ -8,6 +8,14 @@
     hash = "sha256-7DszvbCNTjpzGRmpIVAWXk20P0/XTrWZ79KSOGLrUWY=";
   };
 
+  simple-tag = testers.invalidateFetcherByDrvHash fetchFromGitHub {
+    name = "simple-tag-nix-source";
+    owner = "NixOS";
+    repo = "nix";
+    rev = "2.3.15";
+    hash = "sha256-7DszvbCNTjpzGRmpIVAWXk20P0/XTrWZ79KSOGLrUWY=";
+  };
+
   sparseCheckout = testers.invalidateFetcherByDrvHash fetchFromGitHub {
     name = "sparse-checkout-nix-source";
     owner = "NixOS";
