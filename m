From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prmers: 4.20.14-alpha-vtrace-memsafe-v63 -> 4.20.97-alpha-v100.51-aevum-v03111
Date: Wed, 15 Jul 2026 03:49:24 +0000
Message-ID: <542057.patch.33b9fc74a3f6@nixpkgs.nixlore.dev>
In-Reply-To: <542057@nixpkgs.nixlore.dev>
References: <542057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542057/commits/33b9fc74a3f62bb25c05953b0a828d348826d09f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prmers/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/prmers/package.nix b/pkgs/by-name/pr/prmers/package.nix
index 2fa6a19fc63a..2fa2c0240c42 100644
--- a/pkgs/by-name/pr/prmers/package.nix
+++ b/pkgs/by-name/pr/prmers/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "prmers";
-  version = "4.20.14-alpha-vtrace-memsafe-v63";
+  version = "4.20.97-alpha-v100.51-aevum-v03111";
 
   src = fetchFromGitHub {
     owner = "cherubrock-seb";
     repo = "PrMers";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QnQTAwsReKY7Rqm8spXmHZwfrw5VCsOOAtvhzE4GmHg=";
+    hash = "sha256-iojV9cCNkBdSDgAbNc5HZrxbzM6w3sazya8pY5hk2+w=";
   };
 
   enableParallelBuilding = true;
