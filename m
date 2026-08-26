From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-tools: 2026.2 -> 2026.2.1
Date: Wed, 26 Aug 2026 03:19:14 +0000
Message-ID: <556610.patch.bc8bdb46dd4c@nixpkgs.nixlore.dev>
In-Reply-To: <556610@nixpkgs.nixlore.dev>
References: <556610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556610/commits/bc8bdb46dd4ceac78970f8bc47f4876287da6e22
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-tools/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/go-tools/package.nix b/pkgs/by-name/go/go-tools/package.nix
index 43f71b50178b..5b2f761d1d37 100644
--- a/pkgs/by-name/go/go-tools/package.nix
+++ b/pkgs/by-name/go/go-tools/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "go-tools";
-  version = "2026.2";
+  version = "2026.2.1";
 
   src = fetchFromGitHub {
     owner = "dominikh";
     repo = "go-tools";
     tag = finalAttrs.version;
-    sha256 = "sha256-VAiruj8dpN2LnJ8+V4YRpkht0Igl7teakqqickBxiWs=";
+    sha256 = "sha256-wellofnfLW4lQy68UQyFJfvrKCfrZ/EllLODX1g9taY=";
   };
 
   vendorHash = "sha256-3no4wPqFG0RfSsWB0z8EYxeoZ30t+Zf7ZayzFCLEm2A=";
