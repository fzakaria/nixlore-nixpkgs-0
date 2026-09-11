From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] asmjit: 0-unstable-2026-03-26 -> 0-unstable-2026-10-16
Date: Fri, 11 Sep 2026 09:49:16 +0000
Message-ID: <562225.patch.bb132ff19acf@nixpkgs.nixlore.dev>
In-Reply-To: <562225@nixpkgs.nixlore.dev>
References: <562225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562225/commits/bb132ff19acfa5a2812dff9ba66b80014c2a4033
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asmjit/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/as/asmjit/package.nix b/pkgs/by-name/as/asmjit/package.nix
index ca0c8353e7e3..12a9ae40ca98 100644
--- a/pkgs/by-name/as/asmjit/package.nix
+++ b/pkgs/by-name/as/asmjit/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation {
   pname = "asmjit";
-  version = "0-unstable-2026-03-26";
+  version = "0-unstable-2026-10-16";
 
   src = fetchFromGitHub {
     owner = "asmjit";
     repo = "asmjit";
-    rev = "0bd5787b54b575ed94bf32ac452153b34385c514";
-    hash = "sha256-mBnpoTG2c6RrTjOYSIeIANQKE6Uvd3/dnBGDnw3AfSA=";
+    rev = "0464e1c8f1f43c861a0c73d4e59437fff255cdd9";
+    hash = "sha256-IXfwtENNddgUflVP4W6uEQVUQgIpvLoieFucP21hFNE=";
   };
 
   nativeBuildInputs = [
