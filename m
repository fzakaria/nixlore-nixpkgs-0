From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] converged-security-suite: 2.8.1 -> 2.8.2
Date: Mon, 15 Dec 2025 15:07:16 +0000
Message-ID: <471051.patch.613729afee08@nixpkgs.nixlore.dev>
In-Reply-To: <471051@nixpkgs.nixlore.dev>
References: <471051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471051/commits/613729afee085a88fbd295173190d5f962a0f081
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/converged-security-suite/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/converged-security-suite/package.nix b/pkgs/by-name/co/converged-security-suite/package.nix
index 3a443b5ea733..4bac4109dd3c 100644
--- a/pkgs/by-name/co/converged-security-suite/package.nix
+++ b/pkgs/by-name/co/converged-security-suite/package.nix
@@ -7,16 +7,16 @@
 buildGoModule (finalAttrs: {
   pname = "converged-security-suite";
 
-  version = "2.8.1";
+  version = "2.8.2";
 
   src = fetchFromGitHub {
     owner = "9elements";
     repo = "converged-security-suite";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/TsKKBrwiwPVyfmDvzouVRyAPLVPsLZFmIIzl0gJWL4=";
+    hash = "sha256-Y/fSkOvTy2EuLBzVWd/U4wSnnCQrHsDr2G8Wf4EzmTk=";
   };
 
-  vendorHash = "sha256-p1r6LS0h5NbUdGUHEPtZydXNOjyz7jXegmbFBl38MEI=";
+  vendorHash = "sha256-KAtkvlldLb+1vVcec3Q34UNxu1Kj/37bjy8yjPoP5NM=";
 
   subPackages = [
     "cmd/core/bg-prov"
