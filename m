From: "Hans Joachim Kliemeck" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.backports.zstd: fix hash
Date: Fri, 24 Oct 2025 07:07:07 +0000
Message-ID: <455143.patch.e304d1e15f46@nixpkgs.nixlore.dev>
In-Reply-To: <455143@nixpkgs.nixlore.dev>
References: <455143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455143/commits/e304d1e15f468a4c11f676b80d2d95ef3f8e1ebd
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

introduced via https://github.com/NixOS/nixpkgs/pull/453680
---
 pkgs/development/python-modules/backports-zstd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/backports-zstd/default.nix b/pkgs/development/python-modules/backports-zstd/default.nix
index 6050f2c4975b..afdbc476f92d 100644
--- a/pkgs/development/python-modules/backports-zstd/default.nix
+++ b/pkgs/development/python-modules/backports-zstd/default.nix
@@ -17,7 +17,7 @@ buildPythonPackage rec {
     repo = "backports.zstd";
     tag = "v${version}";
     fetchSubmodules = true;
-    hash = "sha256-MRtj40vjCPtV9/RDgun/APzva4lv+TnXeBKD9RNlkII=";
+    hash = "sha256-PNM/iaj4r2M1IYh6RDRVMm4gn/UMHqlxnI5Lh4DTRmQ=";
   };
 
   postPatch = ''
