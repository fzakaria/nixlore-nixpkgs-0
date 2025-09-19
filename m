From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] copyright-update: 2016.1018 -> 2025.0404
Date: Fri, 19 Sep 2025 12:50:25 +0000
Message-ID: <444335.patch.e23c623d152e@nixpkgs.nixlore.dev>
In-Reply-To: <444335@nixpkgs.nixlore.dev>
References: <444335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444335/commits/e23c623d152eae419c939679d8b12492820e8236
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/copyright-update/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/copyright-update/package.nix b/pkgs/by-name/co/copyright-update/package.nix
index 9ec1b850af22..d4af9d979653 100644
--- a/pkgs/by-name/co/copyright-update/package.nix
+++ b/pkgs/by-name/co/copyright-update/package.nix
@@ -7,14 +7,14 @@
 
 stdenv.mkDerivation rec {
   pname = "copyright-update";
-  version = "2016.1018";
+  version = "2025.0404";
 
   src = fetchFromGitHub {
     name = "${pname}-${version}-src";
     owner = "jaalto";
     repo = "project--copyright-update";
     rev = "release/${version}";
-    sha256 = "1kj6jlgyxrgvrpv7fcgbibfqqa83xljp17v6sas42dlb105h6sgd";
+    sha256 = "sha256-FeKWCgCDA77iJ/cWtfx6hXSyWxwmlkW4EidPxy1W9VY=";
   };
 
   buildInputs = [ perl ];
