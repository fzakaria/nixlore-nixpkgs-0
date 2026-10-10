From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go2tv: 2.6.1 -> 2.8.0
Date: Sat, 10 Oct 2026 00:13:01 +0000
Message-ID: <572293.patch.01ea26cdd4f0@nixpkgs.nixlore.dev>
In-Reply-To: <572293@nixpkgs.nixlore.dev>
References: <572293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572293/commits/01ea26cdd4f092c10e0b27a1c4384567ef55de18
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go2tv/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/go2tv/package.nix b/pkgs/by-name/go/go2tv/package.nix
index 58e778b191be..5b8b1596f45b 100644
--- a/pkgs/by-name/go/go2tv/package.nix
+++ b/pkgs/by-name/go/go2tv/package.nix
@@ -19,16 +19,16 @@
 
 buildGoModule rec {
   pname = "go2tv" + lib.optionalString (!withGui) "-lite";
-  version = "2.6.1";
+  version = "2.8.0";
 
   src = fetchFromGitHub {
     owner = "alexballas";
     repo = "go2tv";
     tag = "v${version}";
-    hash = "sha256-om2oqjlk/Jg1q7HTdGv41PYRXViDtQkhYa6rqe3uCfI=";
+    hash = "sha256-+09OP0e7sjV1efFcDhqEYJ9Xkji8/eyeMNKVN3yUe0k=";
   };
 
-  vendorHash = "sha256-tabupT5OF1BzMWuSNPEe7G6DF/PJWZ7WeRLNHefYvP0=";
+  vendorHash = "sha256-EJ+GPCujxdoLYsySgZS6GUbVlbUk7ATueDKcFHXqLSg=";
 
   nativeBuildInputs = [ pkg-config ];
 
