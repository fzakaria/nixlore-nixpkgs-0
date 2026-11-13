From: "Marc Bornand" <dev.mbornand@systemb.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oidc-agent: 5.3.8 -> 5.3.9
Date: Fri, 13 Nov 2026 14:36:52 +0000
Message-ID: <587709.patch.8c8dff5432f4@nixpkgs.nixlore.dev>
In-Reply-To: <587709@nixpkgs.nixlore.dev>
References: <587709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587709/commits/8c8dff5432f453018f33b5aa9edb8669a1c82478
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oi/oidc-agent/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/oi/oidc-agent/package.nix b/pkgs/by-name/oi/oidc-agent/package.nix
index 2f721f059b71..76c7725c4cd0 100644
--- a/pkgs/by-name/oi/oidc-agent/package.nix
+++ b/pkgs/by-name/oi/oidc-agent/package.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "oidc-agent";
-  version = "5.3.8";
+  version = "5.3.9";
 
   src = fetchFromGitHub {
     owner = "indigo-dc";
     repo = "oidc-agent";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-n88PQgFqsYiFwngaz1LGicVszoiepafshZa5/DiNw3I=";
+    hash = "sha256-vQu8IGCRvGv5FZo1AufSHpBE4TApVSxNgvCQ7p9e8Jk=";
   };
 
   nativeBuildInputs = [
