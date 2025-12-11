From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openfortivpn: 1.23.1 -> 1.24.1
Date: Thu, 11 Dec 2025 11:09:17 +0000
Message-ID: <469870.patch.0db5ba48a274@nixpkgs.nixlore.dev>
In-Reply-To: <469870@nixpkgs.nixlore.dev>
References: <469870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469870/commits/0db5ba48a27478c5eb4f596b373cd3300f2a553d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openfortivpn/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openfortivpn/package.nix b/pkgs/by-name/op/openfortivpn/package.nix
index 1990fb6b7e3a..cdf297b3db40 100644
--- a/pkgs/by-name/op/openfortivpn/package.nix
+++ b/pkgs/by-name/op/openfortivpn/package.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "openfortivpn";
-  version = "1.23.1";
+  version = "1.24.1";
 
   src = fetchFromGitHub {
     owner = "adrienverge";
     repo = "openfortivpn";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Pv9v7e5xPTIrgqldBDtTFxW+aIjbxSeu0sQ9n6HjO9w=";
+    hash = "sha256-zJSEBfhb2dFEOW/sJyB7xFLGGUQLjkz20V80L0ew7J8=";
   };
 
   # we cannot write the config file to /etc and as we don't need the file, so drop it
