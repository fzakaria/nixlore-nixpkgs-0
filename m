From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-fastly-exporter: 10.3.0 -> 10.4.0
Date: Sun, 15 Nov 2026 20:23:34 +0000
Message-ID: <588733.patch.82f64017a244@nixpkgs.nixlore.dev>
In-Reply-To: <588733@nixpkgs.nixlore.dev>
References: <588733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588733/commits/82f64017a24481fb8bb3dbd89eaddf055699a704
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-fastly-exporter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-fastly-exporter/package.nix b/pkgs/by-name/pr/prometheus-fastly-exporter/package.nix
index 2eff3cbc9ea8..41014f71c15f 100644
--- a/pkgs/by-name/pr/prometheus-fastly-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-fastly-exporter/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule rec {
   pname = "fastly-exporter";
-  version = "10.3.0";
+  version = "10.4.0";
 
   src = fetchFromGitHub {
     owner = "fastly";
     repo = "fastly-exporter";
     rev = "v${version}";
-    hash = "sha256-zxbbvdgEWbBWKjdWKzu0GTqwE3IOnBYK2WjkSJ8Rb9w=";
+    hash = "sha256-oqrCqT067lx6RbIBOHsKTJVzHyrCHI1dJmmOO8GgqGg=";
   };
 
-  vendorHash = "sha256-TtR2jdccSjNyZ6y5STwJC/isI1Nqno7lUu5iNBr+KCg=";
+  vendorHash = "sha256-O5FDjG01YozioA7EXfqY1q1DMmUuHQIkdp+egoJNg3A=";
 
   passthru.tests = {
     inherit (nixosTests.prometheus-exporters) fastly;
