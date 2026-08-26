From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-fastly-exporter: 10.2.0 -> 10.3.0
Date: Wed, 26 Aug 2026 06:09:52 +0000
Message-ID: <556630.patch.1a539169916a@nixpkgs.nixlore.dev>
In-Reply-To: <556630@nixpkgs.nixlore.dev>
References: <556630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556630/commits/1a539169916a5054269d904cd2591a8fc88fa68a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-fastly-exporter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-fastly-exporter/package.nix b/pkgs/by-name/pr/prometheus-fastly-exporter/package.nix
index fee7411e6dff..2eff3cbc9ea8 100644
--- a/pkgs/by-name/pr/prometheus-fastly-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-fastly-exporter/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule rec {
   pname = "fastly-exporter";
-  version = "10.2.0";
+  version = "10.3.0";
 
   src = fetchFromGitHub {
     owner = "fastly";
     repo = "fastly-exporter";
     rev = "v${version}";
-    hash = "sha256-MlEscksRj3FR6tDzCZDaQ5iOhLubqvxYdXNH7HCcpfM=";
+    hash = "sha256-zxbbvdgEWbBWKjdWKzu0GTqwE3IOnBYK2WjkSJ8Rb9w=";
   };
 
-  vendorHash = "sha256-83qUoQNiQ3D2Bm6D4DoVZDEO8EtUmxBXlpV6F+N1eSA=";
+  vendorHash = "sha256-TtR2jdccSjNyZ6y5STwJC/isI1Nqno7lUu5iNBr+KCg=";
 
   passthru.tests = {
     inherit (nixosTests.prometheus-exporters) fastly;
