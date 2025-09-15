From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flac2all: 5.1 -> 5.4
Date: Mon, 15 Sep 2025 06:01:27 +0000
Message-ID: <443073.patch.27175b70df38@nixpkgs.nixlore.dev>
In-Reply-To: <443073@nixpkgs.nixlore.dev>
References: <443073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443073/commits/27175b70df38cc9235470f6133a50d2e758bac7e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flac2all/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fl/flac2all/package.nix b/pkgs/by-name/fl/flac2all/package.nix
index 93ce231f9c54..50ed431311e5 100644
--- a/pkgs/by-name/fl/flac2all/package.nix
+++ b/pkgs/by-name/fl/flac2all/package.nix
@@ -11,12 +11,12 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "flac2all";
-  version = "5.1";
+  version = "5.4";
   format = "pyproject";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "OBjlr7cbSx2WOIfZUNwHy5Hpb2Fmh3vmZdc70JiWsiI=";
+    sha256 = "sha256-UGrkCQcpNzWH2hIRd1oTDryUeDumgHKuuxsbC87xaUI=";
   };
 
   # Not sure why this is needed, but setup.py expects this to be set
