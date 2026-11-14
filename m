From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go2tv: 2.8.0 -> 2.9.0
Date: Sat, 14 Nov 2026 20:38:46 +0000
Message-ID: <588339.patch.3e8c86f1b160@nixpkgs.nixlore.dev>
In-Reply-To: <588339@nixpkgs.nixlore.dev>
References: <588339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588339/commits/3e8c86f1b160324e68eb4f32e8032b081c2a6d4d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go2tv/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/go2tv/package.nix b/pkgs/by-name/go/go2tv/package.nix
index 5b8b1596f45b..ed7023aef8bd 100644
--- a/pkgs/by-name/go/go2tv/package.nix
+++ b/pkgs/by-name/go/go2tv/package.nix
@@ -19,16 +19,16 @@
 
 buildGoModule rec {
   pname = "go2tv" + lib.optionalString (!withGui) "-lite";
-  version = "2.8.0";
+  version = "2.9.0";
 
   src = fetchFromGitHub {
     owner = "alexballas";
     repo = "go2tv";
     tag = "v${version}";
-    hash = "sha256-+09OP0e7sjV1efFcDhqEYJ9Xkji8/eyeMNKVN3yUe0k=";
+    hash = "sha256-m/nBcD6zT32/FTmHeeV6POx0iU6+3oPVZOiyVwDgyHs=";
   };
 
-  vendorHash = "sha256-EJ+GPCujxdoLYsySgZS6GUbVlbUk7ATueDKcFHXqLSg=";
+  vendorHash = "sha256-Mm2RmqeGofF+bNZ6K3BmCOU3AG2tB4Qo5y5PQh2VloU=";
 
   nativeBuildInputs = [ pkg-config ];
 
