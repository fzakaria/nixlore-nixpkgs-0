From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] txtpbfmt: 0-unstable-2025-10-16 -> 0-unstable-2025-11-24
Date: Wed, 26 Nov 2025 16:59:02 +0000
Message-ID: <465307.patch.4b2911d785e7@nixpkgs.nixlore.dev>
In-Reply-To: <465307@nixpkgs.nixlore.dev>
References: <465307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465307/commits/4b2911d785e749c661d92f3552d5dfbb33b09b94
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tx/txtpbfmt/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tx/txtpbfmt/package.nix b/pkgs/by-name/tx/txtpbfmt/package.nix
index b9ff82ddf66e..855aa5aae6e0 100644
--- a/pkgs/by-name/tx/txtpbfmt/package.nix
+++ b/pkgs/by-name/tx/txtpbfmt/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule {
   pname = "txtpbfmt";
-  version = "0-unstable-2025-10-16";
+  version = "0-unstable-2025-11-24";
 
   src = fetchFromGitHub {
     owner = "protocolbuffers";
     repo = "txtpbfmt";
-    rev = "16587c79cd916daf09ade0a7d72e6a5de7c81f81";
-    hash = "sha256-3rzsw6CvN8mzjRM8OCDNvVquQNx+82NPeHizNOF+g54=";
+    rev = "fcb97cc64c7b79be3b13acde32afe2e1ab7563cf";
+    hash = "sha256-cDNMMAEYOqEjX9UFX13YfGMZJFfwaaqkgpXkCvFx/L8=";
   };
 
   vendorHash = "sha256-aeYa7a/oKH2dxXHRkkqyh7f04citRDGQxAaKQTJst4o=";
