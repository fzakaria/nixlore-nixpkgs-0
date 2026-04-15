From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] implot: 0.17 -> 1.1
Date: Wed, 15 Apr 2026 18:53:15 +0000
Message-ID: <510384.patch.53b583633df1@nixpkgs.nixlore.dev>
In-Reply-To: <510384@nixpkgs.nixlore.dev>
References: <510384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510384/commits/53b583633df1ad59e5993b5566ff13bfdea5fff5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/implot/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/im/implot/package.nix b/pkgs/by-name/im/implot/package.nix
index 5d00625ede02..8f271cc22b67 100644
--- a/pkgs/by-name/im/implot/package.nix
+++ b/pkgs/by-name/im/implot/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation rec {
   pname = "implot";
-  version = "0.17";
+  version = "1.1";
 
   src = fetchFromGitHub {
     owner = "epezent";
     repo = "implot";
     rev = "v${version}";
-    hash = "sha256-HNzNRHPLr352EDkAci4nx5qQnPI308rGH8yHkF+n5OY=";
+    hash = "sha256-PEqwmnPeDHt0LzO58jqwoYYgJmRIxpA4cZpo3YY3Zhw=";
   };
 
   cmakeRules = "${vcpkg.src}/ports/implot";
