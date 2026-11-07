From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gdu: 5.38.0 -> 5.39.0
Date: Sat, 07 Nov 2026 00:08:59 +0000
Message-ID: <584210.patch.f9bd02062400@nixpkgs.nixlore.dev>
In-Reply-To: <584210@nixpkgs.nixlore.dev>
References: <584210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584210/commits/f9bd020624008d7501bae1d969a2db04212887b7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gd/gdu/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gd/gdu/package.nix b/pkgs/by-name/gd/gdu/package.nix
index 1904750d6bd3..00af42360338 100644
--- a/pkgs/by-name/gd/gdu/package.nix
+++ b/pkgs/by-name/gd/gdu/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "gdu";
-  version = "5.38.0";
+  version = "5.39.0";
 
   src = fetchFromGitHub {
     owner = "dundee";
     repo = "gdu";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yH0pcbw03yZXft7i93w8Rx+iR20xLJjjO7EfKoAnkao=";
+    hash = "sha256-TNfUjSycutde9zEvnt1SR5SHNesQsfBIy+pe7vYK8to=";
   };
 
-  vendorHash = "sha256-zdWtDT+0Q0+6knzLrgfge+s3Np3sU+q2WG7lxEERCtQ=";
+  vendorHash = "sha256-C32y1JEKWmQHjB2Y29rC/hnohPDcDPO0yRS9HQvTY/U=";
 
   nativeBuildInputs = [
     installShellFiles
