From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/29] python3Packages.tracing: switch src to debian.mcc.ac.uk
Date: Sun, 14 Dec 2025 16:01:19 +0000
Message-ID: <470777.patch.390ae425c0fd@nixpkgs.nixlore.dev>
In-Reply-To: <470777@nixpkgs.nixlore.dev>
References: <470777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470777/commits/390ae425c0fd29b0b38ef14058175a3bf7c2e5c7
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tracing/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tracing/default.nix b/pkgs/development/python-modules/tracing/default.nix
index 5628f0cfd5a6..39ad0aeac19b 100644
--- a/pkgs/development/python-modules/tracing/default.nix
+++ b/pkgs/development/python-modules/tracing/default.nix
@@ -11,8 +11,8 @@ buildPythonPackage rec {
   format = "setuptools";
 
   src = fetchurl {
-    url = "http://code.liw.fi/debian/pool/main/p/python-tracing/python-tracing_${version}.orig.tar.gz";
-    sha256 = "1l4ybj5rvrrcxf8csyq7qx52izybd502pmx70zxp46gxqm60d2l0";
+    url = "https://debian.mcc.ac.uk/debian/pool/main/p/python-tracing/python-tracing_${version}.orig.tar.gz";
+    hash = "sha256-Mx8pvaE/HgLYfjcX9BeiRqUKdHNRjt57ZC/Zm35vhW4";
   };
 
   buildInputs = [ sphinx ];
