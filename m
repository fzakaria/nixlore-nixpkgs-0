From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] s2n-tls: 1.7.12 -> 1.7.15
Date: Wed, 09 Dec 2026 10:40:19 +0000
Message-ID: <599779.patch.2f156aaea74d@nixpkgs.nixlore.dev>
In-Reply-To: <599779@nixpkgs.nixlore.dev>
References: <599779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599779/commits/2f156aaea74d5b47a94febb0ade6ae3682cd5875
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/s2/s2n-tls/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/s2/s2n-tls/package.nix b/pkgs/by-name/s2/s2n-tls/package.nix
index 201c70440d84..80a880dc26b8 100644
--- a/pkgs/by-name/s2/s2n-tls/package.nix
+++ b/pkgs/by-name/s2/s2n-tls/package.nix
@@ -9,13 +9,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "s2n-tls";
-  version = "1.7.12";
+  version = "1.7.15";
 
   src = fetchFromGitHub {
     owner = "aws";
     repo = "s2n-tls";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2DbRhS4TQCK8ttFLVlIL9QYa1LHMJSoZWF9q7qVqGaY=";
+    hash = "sha256-elxb/PBqFNYlWsibHdic2mhfJuTRLXGPANdCzpwiXXA=";
   };
 
   outputs = [
