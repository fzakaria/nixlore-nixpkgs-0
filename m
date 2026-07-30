From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tremotesf: 2.10.0 -> 2.10.1
Date: Thu, 30 Jul 2026 06:01:29 +0000
Message-ID: <547311.patch.2a0fdccdc53d@nixpkgs.nixlore.dev>
In-Reply-To: <547311@nixpkgs.nixlore.dev>
References: <547311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547311/commits/2a0fdccdc53df97252636a2e49cc3fad43ff2c30
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tremotesf/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/tremotesf/package.nix b/pkgs/by-name/tr/tremotesf/package.nix
index f795830beb0a..255283e2f0bc 100644
--- a/pkgs/by-name/tr/tremotesf/package.nix
+++ b/pkgs/by-name/tr/tremotesf/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tremotesf";
-  version = "2.10.0";
+  version = "2.10.1";
 
   src = fetchFromGitHub {
     owner = "equeim";
     repo = "tremotesf2";
     tag = finalAttrs.version;
-    hash = "sha256-1BDCwXlTTB+MkpQacCuHHQaEafEWujAIuYzbxi9XjWc=";
+    hash = "sha256-x7OH6aWL9+8s7HdX8HZfwQQA10m5MByD+TPsdkeDSV0=";
     # We need this for src/libtremotesf
     fetchSubmodules = true;
   };
