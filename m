From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rpm-sequoia: 1.10.0 -> 1.10.3
Date: Sat, 14 Feb 2026 20:48:47 +0000
Message-ID: <490502.patch.61a222b7b123@nixpkgs.nixlore.dev>
In-Reply-To: <490502@nixpkgs.nixlore.dev>
References: <490502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490502/commits/61a222b7b123f421db2d880c7694863ec547c151
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rp/rpm-sequoia/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rp/rpm-sequoia/package.nix b/pkgs/by-name/rp/rpm-sequoia/package.nix
index c0454dc67337..d638ee8bf32f 100644
--- a/pkgs/by-name/rp/rpm-sequoia/package.nix
+++ b/pkgs/by-name/rp/rpm-sequoia/package.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "rpm-sequoia";
-  version = "1.10.0";
+  version = "1.10.3";
 
   src = fetchFromGitHub {
     owner = "rpm-software-management";
     repo = "rpm-sequoia";
     tag = "v${version}";
-    hash = "sha256-/PdbCBpEWig+acLvrN5nhJ6ca+tAh2bpqDLTRJoFuWU=";
+    hash = "sha256-16nCWSAubI65+sNiiujmnlpbXAta5ONDPU7c1YFUT9Y=";
   };
 
-  cargoHash = "sha256-Qi46nlgX/k2rRAvCToXkfZpjt7ERu25/4WUIIQUOC/I=";
+  cargoHash = "sha256-sR5wytrF8B3Tjm7uYXpI4ZLH2nBttgf/5S0KoSP1dLU=";
 
   patches = [
     ./objdump.patch
