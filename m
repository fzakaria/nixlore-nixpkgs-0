From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ntfy-sh: 2.37.2 -> 2.38.1
Date: Sat, 21 Nov 2026 17:20:45 +0000
Message-ID: <591383.patch.2fea9891f494@nixpkgs.nixlore.dev>
In-Reply-To: <591383@nixpkgs.nixlore.dev>
References: <591383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591383/commits/2fea9891f494dfc21760bfcfc5e2a53dcd4387b1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nt/ntfy-sh/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/nt/ntfy-sh/package.nix b/pkgs/by-name/nt/ntfy-sh/package.nix
index ebf1f5599dc2..971de9405d65 100644
--- a/pkgs/by-name/nt/ntfy-sh/package.nix
+++ b/pkgs/by-name/nt/ntfy-sh/package.nix
@@ -18,7 +18,7 @@ buildGoModule (
     ui = buildNpmPackage {
       inherit (finalAttrs) src version;
       pname = "ntfy-sh-ui";
-      npmDepsHash = "sha256-TA/QMSoNdfVg3GkBixvh1vvzMpxyc1xH9oBGQ0sLhto=";
+      npmDepsHash = "sha256-vu+iRF2CciLPryMhJ/o7wfUykSgaty7QRggJWBfhlIA=";
 
       prePatch = ''
         cd web/
@@ -38,16 +38,16 @@ buildGoModule (
   in
   {
     pname = "ntfy-sh";
-    version = "2.37.2";
+    version = "2.38.1";
 
     src = fetchFromGitHub {
       owner = "binwiederhier";
       repo = "ntfy";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-1P2Z/wUeRJIuAq3EU4MpTUlw3YyDY0QCM0U8JQyoOoE=";
+      hash = "sha256-T9AuvI9VH2qul879mSeLrTwCyVQNZ9JBDDs9Mb42e6c=";
     };
 
-    vendorHash = "sha256-MRQvbXBKZv5M0VGqB47bSNaDxNax6cs16onvB6dFFi8=";
+    vendorHash = "sha256-KM+aPn3SkonG4r8N6HwLNIC9afxaTI65pHQsOoIkLek=";
 
     doCheck = false;
 
