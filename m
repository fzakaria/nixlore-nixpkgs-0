From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hss: 1.0.1 -> 1.1.0
Date: Wed, 10 Jun 2026 23:24:29 +0000
Message-ID: <530545.patch.6b7defceaf97@nixpkgs.nixlore.dev>
In-Reply-To: <530545@nixpkgs.nixlore.dev>
References: <530545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530545/commits/6b7defceaf971f16d315bfa1270683a1daac4e42
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hs/hss/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hs/hss/package.nix b/pkgs/by-name/hs/hss/package.nix
index e3f1104af783..8fd462d86830 100644
--- a/pkgs/by-name/hs/hss/package.nix
+++ b/pkgs/by-name/hs/hss/package.nix
@@ -17,12 +17,12 @@ buildRubyGem rec {
   name = "hss-${version}";
   inherit ruby;
   gemName = "hss";
-  version = "1.0.1";
-  source.sha256 = "0hdfpxxqsh6gisn8mm0knsl1aig9fir0h2x9sirk3gr36qbz5xa4";
+  version = "1.1.0";
+  source.sha256 = "0zfgsiqy2c99c6hlg69bzj83kn6clkw1jmz6n6xh9ap4hz17blgm";
 
   postInstall = ''
     substituteInPlace $GEM_HOME/gems/${gemName}-${version}/bin/hss \
-      --replace \
+      --replace-fail \
         "'ssh'" \
         "'${openssh}/bin/ssh'"
   '';
