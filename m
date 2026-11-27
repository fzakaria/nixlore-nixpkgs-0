From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyroscope: 2.4.3 -> 2.4.4
Date: Fri, 27 Nov 2026 05:49:37 +0000
Message-ID: <593978.patch.40949202ba17@nixpkgs.nixlore.dev>
In-Reply-To: <593978@nixpkgs.nixlore.dev>
References: <593978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593978/commits/40949202ba176e6ecbf41d7459f17fe66c969260
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pyroscope/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/py/pyroscope/package.nix b/pkgs/by-name/py/pyroscope/package.nix
index 66112de881a2..7a2033a8ff27 100644
--- a/pkgs/by-name/py/pyroscope/package.nix
+++ b/pkgs/by-name/py/pyroscope/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "pyroscope";
-  version = "2.4.3";
+  version = "2.4.4";
 
   src = fetchFromGitHub {
     owner = "grafana";
     repo = "pyroscope";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-tLO51OhFvcYHJWb7T7wLslQdKLWkWzxGpoJdAS73/44=";
+    hash = "sha256-jmNfhcPJUeuNk7/ebgJLMxkrkIQWqiOYhE98Mkj8XY8=";
   };
 
-  vendorHash = "sha256-/gwcnBXACNB8fBX/yDQrDIsVm8IkDooa6hXsrReJXIc=";
+  vendorHash = "sha256-3r3D/d4DhGb5Td5334oOn9COKIPg2djA4gyBwMjZYJw=";
   proxyVendor = true;
 
   subPackages = [
