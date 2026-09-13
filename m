From: "Boris Nagaev" <bnagaev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cwtch: 0.2.1 -> 0.3.1
Date: Sun, 13 Sep 2026 20:04:02 +0000
Message-ID: <563000.patch.99685a92dbfb@nixpkgs.nixlore.dev>
In-Reply-To: <563000@nixpkgs.nixlore.dev>
References: <563000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563000/commits/99685a92dbfb048ff19adf8bacddd0b430f2409a
X-GitHub-Login: starius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cw/cwtch/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cw/cwtch/package.nix b/pkgs/by-name/cw/cwtch/package.nix
index 1f01e78e0999..3d08e39bcd6a 100644
--- a/pkgs/by-name/cw/cwtch/package.nix
+++ b/pkgs/by-name/cw/cwtch/package.nix
@@ -6,16 +6,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "libcwtch";
-  version = "0.2.1";
+  version = "0.3.1";
   # This Gitea instance has archive downloads disabled, so: fetchgit
   src = fetchgit {
     url = "https://git.openprivacy.ca/cwtch.im/autobindings.git";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-Il4jADldw/tnRRiecCUrddKEvJ8WHvyT4s4zxSXqrnM=";
+    hash = "sha256-2cxCLn3yDIsMkZzWVzBSTYHAoqifVCdMs2ygSGe3Ggw=";
   };
 
   proxyVendor = true;
-  vendorHash = "sha256-2Bs4cBQ+z5fqEvQ3xu31EngzdUZzZIl0sFsSjD60n2A=";
+  vendorHash = "sha256-q9h96TPE2BpyG6IzIX0ViGCIjPNsN4+wkGKr9L+hn5c=";
 
   postPatch = ''
     substituteInPlace Makefile \
