From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/52] gvm-tools: switch to python3Packages set from python3.pkgs
Date: Mon, 27 Apr 2026 22:09:31 +0000
Message-ID: <514227.patch.5ce8ed743085@nixpkgs.nixlore.dev>
In-Reply-To: <514227@nixpkgs.nixlore.dev>
References: <514227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514227/commits/5ce8ed743085eb6d3595d726aa4d01ba94cb67b0
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 46ae0ede4a0d..df0e6b9b430d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2459,7 +2459,7 @@ with pkgs;
 
   gup = callPackage ../development/tools/build-managers/gup { };
 
-  gvm-tools = with python3.pkgs; toPythonApplication gvm-tools;
+  gvm-tools = with python3Packages; toPythonApplication gvm-tools;
 
   gzip = callPackage ../tools/compression/gzip { };
 
