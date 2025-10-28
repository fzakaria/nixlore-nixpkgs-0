From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kine: 0.14.5 -> 0.14.9
Date: Tue, 28 Oct 2025 19:55:16 +0000
Message-ID: <456555.patch.22d9407058e1@nixpkgs.nixlore.dev>
In-Reply-To: <456555@nixpkgs.nixlore.dev>
References: <456555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456555/commits/22d9407058e19f306941d8ce1906953e2d8f1633
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kine/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ki/kine/package.nix b/pkgs/by-name/ki/kine/package.nix
index 9245a65a6f5b..9c2c183444c9 100644
--- a/pkgs/by-name/ki/kine/package.nix
+++ b/pkgs/by-name/ki/kine/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule rec {
   pname = "kine";
-  version = "0.14.5";
+  version = "0.14.9";
 
   src = fetchFromGitHub {
     owner = "k3s-io";
     repo = "kine";
     rev = "v${version}";
-    hash = "sha256-2I/igT7AjiPhLpK1pM5V2FvOF4Oc897HbsBMiwCnx/o=";
+    hash = "sha256-urstgYdmfWenpRIlvh0i91Ir97c6ZZo+G+YGyMHEfIE=";
   };
 
-  vendorHash = "sha256-Qx4yId072JhuXjF0Xd1/DnsnbsMlfuiwFqDKKw4rDLM=";
+  vendorHash = "sha256-JDduMpE5+EfIs+Q1zbqmk3hcoQFvxJSkCbFw7KZJsCk=";
 
   ldflags = [
     "-s"
