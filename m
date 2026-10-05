From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gdu: 5.37.0 -> 5.38.0
Date: Mon, 05 Oct 2026 10:56:29 +0000
Message-ID: <570463.patch.481ad591860f@nixpkgs.nixlore.dev>
In-Reply-To: <570463@nixpkgs.nixlore.dev>
References: <570463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570463/commits/481ad591860fca95b35c62d861af00d4b533e963
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gd/gdu/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gd/gdu/package.nix b/pkgs/by-name/gd/gdu/package.nix
index 787e088c98a7..1904750d6bd3 100644
--- a/pkgs/by-name/gd/gdu/package.nix
+++ b/pkgs/by-name/gd/gdu/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "gdu";
-  version = "5.37.0";
+  version = "5.38.0";
 
   src = fetchFromGitHub {
     owner = "dundee";
     repo = "gdu";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-V5Icy4A6hpvNErxroxnzeUNtBHLxeT8QJPpEGmLvWmM=";
+    hash = "sha256-yH0pcbw03yZXft7i93w8Rx+iR20xLJjjO7EfKoAnkao=";
   };
 
-  vendorHash = "sha256-M7KqrXMkiQnmoN3yYGSIyQkwC5b0+e8yJQ5d8WmFtZY=";
+  vendorHash = "sha256-zdWtDT+0Q0+6knzLrgfge+s3Np3sU+q2WG7lxEERCtQ=";
 
   nativeBuildInputs = [
     installShellFiles
