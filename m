From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] holos: 0.106.0 -> 0.107.0
Date: Sat, 05 Dec 2026 14:37:44 +0000
Message-ID: <597952.patch.b87b79f61e3e@nixpkgs.nixlore.dev>
In-Reply-To: <597952@nixpkgs.nixlore.dev>
References: <597952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597952/commits/b87b79f61e3e30a4b758d6ff485cebdbb1f031c9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/holos/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ho/holos/package.nix b/pkgs/by-name/ho/holos/package.nix
index b18249cc3174..67f80bbcc9bd 100644
--- a/pkgs/by-name/ho/holos/package.nix
+++ b/pkgs/by-name/ho/holos/package.nix
@@ -10,16 +10,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "holos";
-  version = "0.106.0";
+  version = "0.107.0";
 
   src = fetchFromGitHub {
     owner = "holos-run";
     repo = "holos";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-IDIqSlHzmX0rdO3frDx5S+x18OJoJKMicQPx2exIMP8=";
+    hash = "sha256-LHyfwHgXJ+lQyADJG7rriK/G0mkx+0mM6EPrU/BXjWE=";
   };
 
-  vendorHash = "sha256-Ev8DuecVz/FVpOBk53ddF6aCRkLt7i6O4D/UU0iumHs=";
+  vendorHash = "sha256-4KA5dEzLNmRHXgwHMf83DtWjBFcoMah2yQiUKa6VJMk=";
 
   ldflags = [
     "-w"
