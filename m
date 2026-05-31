From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bpftune: 0.4-2 -> ol10/bpftune-0.3-2
Date: Sun, 31 May 2026 07:37:33 +0000
Message-ID: <526236.patch.e6e46296e1b8@nixpkgs.nixlore.dev>
In-Reply-To: <526236@nixpkgs.nixlore.dev>
References: <526236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526236/commits/e6e46296e1b837ccb84e8ee116fd6c7ef76fd7a6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bp/bpftune/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bp/bpftune/package.nix b/pkgs/by-name/bp/bpftune/package.nix
index f1ffcc8f6c74..7b0e08d64884 100644
--- a/pkgs/by-name/bp/bpftune/package.nix
+++ b/pkgs/by-name/bp/bpftune/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bpftune";
-  version = "0.4-2";
+  version = "ol10/bpftune-0.3-2";
 
   src = fetchFromGitHub {
     owner = "oracle";
     repo = "bpftune";
     tag = finalAttrs.version;
-    hash = "sha256-clfR2nZKB9ztfUEw+znr9/Rdefv4K+mTeRCSBLIBmVY=";
+    hash = "sha256-SI3AV4By/bO0CYGg6oPVL87bxCj8EA+HDOeGPNtHsos=";
   };
 
   postPatch = ''
