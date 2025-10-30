From: "Leon Erd" <leon.erd@zollsoft.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] autoraise: 5.3 -> 5.6
Date: Thu, 30 Oct 2025 21:28:29 +0000
Message-ID: <457097.patch.26a6a583f818@nixpkgs.nixlore.dev>
In-Reply-To: <457097@nixpkgs.nixlore.dev>
References: <457097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457097/commits/26a6a583f8182bdf38bf6c063fb02a7716c66cd6
X-GitHub-Login: leon-erd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/autoraise/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/au/autoraise/package.nix b/pkgs/by-name/au/autoraise/package.nix
index 769543e4e567..bb010fd065b3 100644
--- a/pkgs/by-name/au/autoraise/package.nix
+++ b/pkgs/by-name/au/autoraise/package.nix
@@ -6,13 +6,13 @@
 }:
 stdenv.mkDerivation rec {
   pname = "autoraise";
-  version = "5.3";
+  version = "5.6";
 
   src = fetchFromGitHub {
     owner = "sbmpost";
     repo = "AutoRaise";
     rev = "v${version}";
-    hash = "sha256-OsvmNHpQ46+cWkR4Nz/9oIgSFSWLfCwZnAnRKRiNm5E=";
+    hash = "sha256-DQyXHZPM/5rt6Vhmyhb/ienvk0ZXzg6zbVAmUYeaOVA=";
   };
 
   buildInputs = [
