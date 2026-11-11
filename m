From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] writefreely: 0.17.2 -> 0.17.3
Date: Wed, 11 Nov 2026 14:00:21 +0000
Message-ID: <586731.patch.f45388256c19@nixpkgs.nixlore.dev>
In-Reply-To: <586731@nixpkgs.nixlore.dev>
References: <586731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586731/commits/f45388256c19ead099a83465d9ef81480a74ebde
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0dc433eed6c74d3440c0eba5ceb5bbda62ff48f6)
---
 pkgs/by-name/wr/writefreely/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wr/writefreely/package.nix b/pkgs/by-name/wr/writefreely/package.nix
index 023b144fb523..ab03cc47bf4a 100644
--- a/pkgs/by-name/wr/writefreely/package.nix
+++ b/pkgs/by-name/wr/writefreely/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "writefreely";
-  version = "0.17.2";
+  version = "0.17.3";
 
   src = fetchFromGitHub {
     owner = "writefreely";
     repo = "writefreely";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-CzIlXy1StXuK8fY3+uZd2pu5hB/MWdJrN+WEdEZEzfk=";
+    sha256 = "sha256-XeLpPe5RKyMAzfl5JV6J1VzNXivXFM/Gd3HoFPNcyvQ=";
   };
 
-  vendorHash = "sha256-RrwcY2DNO90cG8YtTQ0nAkUMNnehd1JByHCw/QtGRNs=";
+  vendorHash = "sha256-KQRd5KvtBIqsvtBC5i2Rje4fVPu1ZsHLkH736H5WTPE=";
 
   ldflags = [
     "-s"
