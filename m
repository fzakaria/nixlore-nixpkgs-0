From: "Justin Buchanan" <justbuchanan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darktable: 5.2.1 -> 5.4.0
Date: Tue, 23 Dec 2025 04:52:25 +0000
Message-ID: <473493.patch.7eea86e9c4ed@nixpkgs.nixlore.dev>
In-Reply-To: <473493@nixpkgs.nixlore.dev>
References: <473493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473493/commits/7eea86e9c4edb957d3fa952f7454e6cbdf1721e5
X-GitHub-Login: justbuchanan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/darktable/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/da/darktable/package.nix b/pkgs/by-name/da/darktable/package.nix
index ebd9a93d58c1..5e214aa5a5b0 100644
--- a/pkgs/by-name/da/darktable/package.nix
+++ b/pkgs/by-name/da/darktable/package.nix
@@ -80,12 +80,12 @@
 }:
 
 stdenv.mkDerivation rec {
-  version = "5.2.1";
+  version = "5.4.0";
   pname = "darktable";
 
   src = fetchurl {
     url = "https://github.com/darktable-org/darktable/releases/download/release-${version}/darktable-${version}.tar.xz";
-    hash = "sha256-AvGqmuk5See8VMNO61/5LCuH+V0lR4Zd9VxgRnVk7hE=";
+    hash = "sha256-K/C66njSeUXPCcM9iATxeeA6g+4Z0ukn/WYOpGrKOxY=";
   };
 
   nativeBuildInputs = [
