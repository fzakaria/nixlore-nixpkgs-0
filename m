From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] homer: 26.08.3 -> 26.11.2
Date: Thu, 12 Nov 2026 16:44:42 +0000
Message-ID: <587269.patch.4e920477d1f9@nixpkgs.nixlore.dev>
In-Reply-To: <587269@nixpkgs.nixlore.dev>
References: <587269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587269/commits/4e920477d1f91b0709ecbbe2c5bffcf171afe9c5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/homer/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ho/homer/package.nix b/pkgs/by-name/ho/homer/package.nix
index e98b3c8d5557..4318fb76e587 100644
--- a/pkgs/by-name/ho/homer/package.nix
+++ b/pkgs/by-name/ho/homer/package.nix
@@ -13,13 +13,13 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "homer";
-  version = "26.08.3";
+  version = "26.11.2";
 
   src = fetchFromGitHub {
     owner = "bastienwirtz";
     repo = "homer";
     rev = "v${version}";
-    hash = "sha256-25XQH6Kn+ydtUUKiIlQQ1WEBXfljkams+yyCht/bLQ8=";
+    hash = "sha256-JLroN80y+V48V7BaXSOH3tgMRDuBfU/alw/yBG7K5rs=";
   };
 
   pnpmDeps = fetchPnpmDeps {
@@ -30,7 +30,7 @@ stdenvNoCC.mkDerivation rec {
       ;
     pnpm = pnpm_10;
     fetcherVersion = 3;
-    hash = "sha256-CpwZYUNZVPTQqEPbH7AqwqkKeA+vLpr7AKr3JfPJYxc=";
+    hash = "sha256-bDGbKKqp6TGFwh2qbBYOnfI8+MwiRheipYBJyrupDKc=";
   };
 
   nativeBuildInputs = [
