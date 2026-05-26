From: "MBanucu" <michael.banucu@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] python3Packages.exfat-raw: update hash for v0.1.1 tag rewrite
Date: Tue, 26 May 2026 19:14:17 +0000
Message-ID: <524550.patch.8c548be76141@nixpkgs.nixlore.dev>
In-Reply-To: <524550@nixpkgs.nixlore.dev>
References: <524550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524550/commits/8c548be7614179f3cf89f9f1b90aed1301353ba1
X-GitHub-Login: MBanucu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/exfat-raw/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/exfat-raw/default.nix b/pkgs/development/python-modules/exfat-raw/default.nix
index b06f84614610..2f54aca7cf64 100644
--- a/pkgs/development/python-modules/exfat-raw/default.nix
+++ b/pkgs/development/python-modules/exfat-raw/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage rec {
     owner = "MBanucu";
     repo = "exfat-raw";
     rev = "v${version}";
-    hash = "sha256-/blT0neRmfgApHk2mVknOrC2feolhU9u8pz232TIfdg=";
+    hash = "sha256-v3OKqzh8eLF0hh1pPc73EIELur94Dw9Ipd7oaR7D0+I=";
   };
 
   nativeBuildInputs = [ setuptools ];
