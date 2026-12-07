From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyroscope: 2.4.4 -> 2.5.1
Date: Mon, 07 Dec 2026 07:15:23 +0000
Message-ID: <598640.patch.bcd7a028dfdc@nixpkgs.nixlore.dev>
In-Reply-To: <598640@nixpkgs.nixlore.dev>
References: <598640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598640/commits/bcd7a028dfdc2df8e4b42890b0b3b3d9e090e60e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pyroscope/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/py/pyroscope/package.nix b/pkgs/by-name/py/pyroscope/package.nix
index 7a2033a8ff27..b8ba78ce9d97 100644
--- a/pkgs/by-name/py/pyroscope/package.nix
+++ b/pkgs/by-name/py/pyroscope/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "pyroscope";
-  version = "2.4.4";
+  version = "2.5.1";
 
   src = fetchFromGitHub {
     owner = "grafana";
     repo = "pyroscope";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-jmNfhcPJUeuNk7/ebgJLMxkrkIQWqiOYhE98Mkj8XY8=";
+    hash = "sha256-Ci3DH4ArgwJ5YOHFM1LjSxYNVuWUb7XMsQy5RaSdKRY=";
   };
 
-  vendorHash = "sha256-3r3D/d4DhGb5Td5334oOn9COKIPg2djA4gyBwMjZYJw=";
+  vendorHash = "sha256-xxMdQ0xmbxzHZEns7vAYpGU2bj9AQglr8bULP5Q7AWA=";
   proxyVendor = true;
 
   subPackages = [
