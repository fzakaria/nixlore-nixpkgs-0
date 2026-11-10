From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cni-plugins: 1.9.1 -> 1.10.0
Date: Tue, 10 Nov 2026 00:41:37 +0000
Message-ID: <585811.patch.52092ffa3e40@nixpkgs.nixlore.dev>
In-Reply-To: <585811@nixpkgs.nixlore.dev>
References: <585811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585811/commits/52092ffa3e40fc5674473ec8d9ae532b98f7e5cb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cn/cni-plugins/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cn/cni-plugins/package.nix b/pkgs/by-name/cn/cni-plugins/package.nix
index f57bbe3679a2..cbfe8f89ab3a 100644
--- a/pkgs/by-name/cn/cni-plugins/package.nix
+++ b/pkgs/by-name/cn/cni-plugins/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule rec {
   pname = "cni-plugins";
-  version = "1.9.1";
+  version = "1.10.0";
 
   src = fetchFromGitHub {
     owner = "containernetworking";
     repo = "plugins";
     rev = "v${version}";
-    hash = "sha256-3OhUvIJPU5Ayc4/po9Rj4Tfa5536aN8bj+51M6Xg5os=";
+    hash = "sha256-JQ9Y8W+A98nZlhn5tDFfi8f+M4+b67pv+TTTc44hZDg=";
   };
 
-  vendorHash = null;
+  vendorHash = "sha256-5BLOV3zCoc/W7CONGmGaxLfYwVec9MBDAdLL6kGTvRw=";
 
   doCheck = false;
 
