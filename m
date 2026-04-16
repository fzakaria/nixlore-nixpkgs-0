From: "Junaid Q" <j@junaidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] cozempic: 1.8.6
Date: Thu, 16 Apr 2026 08:57:06 +0000
Message-ID: <510534.patch.9f9493ab2fa7@nixpkgs.nixlore.dev>
In-Reply-To: <510534@nixpkgs.nixlore.dev>
References: <510534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510534/commits/9f9493ab2fa70a97daff8df16e86da466b356817
X-GitHub-Login: junaidtitan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cozempic/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/cozempic/package.nix b/pkgs/by-name/co/cozempic/package.nix
index 28dd041c65e6..6ba9602eebfd 100644
--- a/pkgs/by-name/co/cozempic/package.nix
+++ b/pkgs/by-name/co/cozempic/package.nix
@@ -6,14 +6,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "cozempic";
-  version = "1.8.3";
+  version = "1.8.6";
   pyproject = true;
 
   __structuredAttrs = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-kOnkKCgnEJnqGYPCKM8M1Wshg5tFDjXHw67KrrQ/yVI=";
+    hash = "sha256-bnLqHlRNrCtKqJ9myPCaZUMw72xUfuO8gi9Ta1RYlxw=";
   };
 
   build-system = [ python3Packages.setuptools ];
