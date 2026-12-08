From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gdu: 5.39.0 -> 6.0.0
Date: Tue, 08 Dec 2026 00:36:54 +0000
Message-ID: <599031.patch.a696975dba90@nixpkgs.nixlore.dev>
In-Reply-To: <599031@nixpkgs.nixlore.dev>
References: <599031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599031/commits/a696975dba90770d2ef43b70d5b658ec23a8f021
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gd/gdu/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gd/gdu/package.nix b/pkgs/by-name/gd/gdu/package.nix
index 00af42360338..adae8afdcf59 100644
--- a/pkgs/by-name/gd/gdu/package.nix
+++ b/pkgs/by-name/gd/gdu/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "gdu";
-  version = "5.39.0";
+  version = "6.0.0";
 
   src = fetchFromGitHub {
     owner = "dundee";
     repo = "gdu";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TNfUjSycutde9zEvnt1SR5SHNesQsfBIy+pe7vYK8to=";
+    hash = "sha256-xwufYmJ1qNyGBABF8eByd3h8HpKHQnFkBkQsBRjfH+4=";
   };
 
-  vendorHash = "sha256-C32y1JEKWmQHjB2Y29rC/hnohPDcDPO0yRS9HQvTY/U=";
+  vendorHash = "sha256-3pUuP5hID3ifmaxj6ooFLMhJuRZq46c8p4dKActqVy0=";
 
   nativeBuildInputs = [
     installShellFiles
