From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cwtch: 0.2.1 -> 1-hybrid
Date: Sun, 02 Aug 2026 06:29:31 +0000
Message-ID: <548339.patch.fecb200c6988@nixpkgs.nixlore.dev>
In-Reply-To: <548339@nixpkgs.nixlore.dev>
References: <548339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548339/commits/fecb200c6988766472ceafe4d567c0ae7ff5823e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cw/cwtch/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cw/cwtch/package.nix b/pkgs/by-name/cw/cwtch/package.nix
index 1f01e78e0999..7e2c830249cf 100644
--- a/pkgs/by-name/cw/cwtch/package.nix
+++ b/pkgs/by-name/cw/cwtch/package.nix
@@ -6,16 +6,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "libcwtch";
-  version = "0.2.1";
+  version = "1-hybrid";
   # This Gitea instance has archive downloads disabled, so: fetchgit
   src = fetchgit {
     url = "https://git.openprivacy.ca/cwtch.im/autobindings.git";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-Il4jADldw/tnRRiecCUrddKEvJ8WHvyT4s4zxSXqrnM=";
+    hash = "sha256-TNl2QMiLVulhdU3U9P6+RD9UMQXmJxSbv1KELZOWkaQ=";
   };
 
   proxyVendor = true;
-  vendorHash = "sha256-2Bs4cBQ+z5fqEvQ3xu31EngzdUZzZIl0sFsSjD60n2A=";
+  vendorHash = "sha256-O0KiZW5b1nMKqi5cCO/0N94/OYjSZH8+pZW1BPh7BRc=";
 
   postPatch = ''
     substituteInPlace Makefile \
