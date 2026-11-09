From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ssmsh: 1.4.9 -> 2.1.0
Date: Mon, 09 Nov 2026 16:11:24 +0000
Message-ID: <585554.patch.fcf918d9eb21@nixpkgs.nixlore.dev>
In-Reply-To: <585554@nixpkgs.nixlore.dev>
References: <585554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585554/commits/fcf918d9eb21374c2cea22ca0635393dd5ea7d43
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ss/ssmsh/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ss/ssmsh/package.nix b/pkgs/by-name/ss/ssmsh/package.nix
index e6303c3b7115..34ee328de2bb 100644
--- a/pkgs/by-name/ss/ssmsh/package.nix
+++ b/pkgs/by-name/ss/ssmsh/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "ssmsh";
-  version = "1.4.9";
+  version = "2.1.0";
 
   src = fetchFromGitHub {
     owner = "bwhaley";
     repo = "ssmsh";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-UmfwDukRVyfX+DmUfRi+KepqFrPtDNImKd22/dI7ytk=";
+    sha256 = "sha256-mRSBMX0pP7joCjd0AJ5qfxRlmrr6OIv1uoB+C+PMvws=";
   };
 
-  vendorHash = "sha256-+7duWRe/haBOZbe18sr2qwg419ieEZwYDb0L3IPLA4A=";
+  vendorHash = "sha256-0hcx1prj6JVgC/Ji/R1wIbGlgqThTylGHyTxKnJ5uWc=";
 
   doCheck = true;
 
