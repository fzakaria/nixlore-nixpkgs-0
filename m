From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intel-ipsec-mb: 2.0.1 -> 2.0.2
Date: Sat, 25 Apr 2026 13:07:41 +0000
Message-ID: <513366.patch.38da185e01ca@nixpkgs.nixlore.dev>
In-Reply-To: <513366@nixpkgs.nixlore.dev>
References: <513366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513366/commits/38da185e01caab2beecafb29de8a6e9c8086f2f8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/intel-ipsec-mb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/in/intel-ipsec-mb/package.nix b/pkgs/by-name/in/intel-ipsec-mb/package.nix
index 0b713d3a0f48..fb215c00a11f 100644
--- a/pkgs/by-name/in/intel-ipsec-mb/package.nix
+++ b/pkgs/by-name/in/intel-ipsec-mb/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "intel-ipsec-mb";
-  version = "2.0.1";
+  version = "2.0.2";
 
   src = fetchFromGitHub {
     owner = "intel";
     repo = "intel-ipsec-mb";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-k/NoPMKbiWZ25tdomsPpv2gfhQuBHxzX6KRT1UY88Ko=";
+    hash = "sha256-ClNzjFDrzX571FVV/jzlM3Sflvs33bttB2pdlhudX8o=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/lib";
