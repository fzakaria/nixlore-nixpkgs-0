From: "Patrik Keller" <git@pkel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dhcpcd: 10.2.4 -> 10.3.0
Date: Mon, 05 Jan 2026 11:12:51 +0000
Message-ID: <477111.patch.bfb200083ab6@nixpkgs.nixlore.dev>
In-Reply-To: <477111@nixpkgs.nixlore.dev>
References: <477111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477111/commits/bfb200083ab6d9022d56209effb56247bdc0ead0
X-GitHub-Login: pkel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dh/dhcpcd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dh/dhcpcd/package.nix b/pkgs/by-name/dh/dhcpcd/package.nix
index 4a9cd199ae05..3f470ffd9cd8 100644
--- a/pkgs/by-name/dh/dhcpcd/package.nix
+++ b/pkgs/by-name/dh/dhcpcd/package.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation rec {
   pname = "dhcpcd";
-  version = "10.2.4";
+  version = "10.3.0";
 
   src = fetchFromGitHub {
     owner = "NetworkConfiguration";
     repo = "dhcpcd";
     rev = "v${version}";
-    sha256 = "sha256-ysaKgF4Cu/S6yhSn/4glA0+Ey54KNp3/1Oh82yE0/PY=";
+    sha256 = "sha256-XbXZkws1eHvN7OEq7clq2kziwwdk04lNrWbJ9RdHExU=";
   };
 
   nativeBuildInputs = [ pkg-config ];
