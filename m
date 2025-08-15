From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] xfce.libxfce4windowing: 4.20.3 -> 4.20.4
Date: Fri, 15 Aug 2025 15:50:01 +0000
Message-ID: <434007.patch.893a22b1a8f5@nixpkgs.nixlore.dev>
In-Reply-To: <434007@nixpkgs.nixlore.dev>
References: <434007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434007/commits/893a22b1a8f59c6e35b0b2e3cfd9edda71828179
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/xfce/libxfce4windowing/-/compare/libxfce4windowing-4.20.3...libxfce4windowing-4.20.4
---
 pkgs/desktops/xfce/core/libxfce4windowing/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/xfce/core/libxfce4windowing/default.nix b/pkgs/desktops/xfce/core/libxfce4windowing/default.nix
index f29ab999f17c..2b08e334a79d 100644
--- a/pkgs/desktops/xfce/core/libxfce4windowing/default.nix
+++ b/pkgs/desktops/xfce/core/libxfce4windowing/default.nix
@@ -23,9 +23,9 @@
 mkXfceDerivation {
   category = "xfce";
   pname = "libxfce4windowing";
-  version = "4.20.3";
+  version = "4.20.4";
 
-  sha256 = "sha256-l58cTz28UPSVfoIpjBCoSwcqdUJfG9e4UlhVYPyEeAs=";
+  sha256 = "sha256-8iLkljuGyJ4giVN5yuOFuTZsrdr8U3avTS/1aRSpaxc=";
 
   nativeBuildInputs = [
     python3
