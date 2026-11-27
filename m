From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terragrunt-atlantis-config: 1.26.2 -> 1.26.3
Date: Fri, 27 Nov 2026 14:47:01 +0000
Message-ID: <594209.patch.4837ef5345dd@nixpkgs.nixlore.dev>
In-Reply-To: <594209@nixpkgs.nixlore.dev>
References: <594209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594209/commits/4837ef5345dd7dd349fac538cc1edd4d8ea1d48a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/terragrunt-atlantis-config/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/terragrunt-atlantis-config/package.nix b/pkgs/by-name/te/terragrunt-atlantis-config/package.nix
index e2e79eda1e1e..836d72cdcecf 100644
--- a/pkgs/by-name/te/terragrunt-atlantis-config/package.nix
+++ b/pkgs/by-name/te/terragrunt-atlantis-config/package.nix
@@ -6,16 +6,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "terragrunt-atlantis-config";
-  version = "1.26.2";
+  version = "1.26.3";
 
   src = fetchFromGitHub {
     owner = "dbccompany";
     repo = "terragrunt-atlantis-config";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QbjofmCsKd2C1+4z5oXnK5jpD0kBafeJdPo24/HTTCs=";
+    hash = "sha256-MR+r1FEF1805SggIanM8S9N0/L8YuU8OA9vW0S0ZfVg=";
   };
 
-  vendorHash = "sha256-VbrzyUaLwj0tvCdH/DZYX+fL7epZI+rv9fOBYGVNho8=";
+  vendorHash = "sha256-K+K0PhgD+TnyNt0LkTu8DhbFlsDwb6QDzq+GU6u3bhw=";
 
   env.CGO_ENABLED = 0;
 
