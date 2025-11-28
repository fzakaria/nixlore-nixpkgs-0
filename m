From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubectl-rook-ceph: fix hashes
Date: Fri, 28 Nov 2025 12:58:31 +0000
Message-ID: <465933.patch.185a4a2f0b7f@nixpkgs.nixlore.dev>
In-Reply-To: <465933@nixpkgs.nixlore.dev>
References: <465933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465933/commits/185a4a2f0b7f17085fde6139ea051031ea2aa911
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream updated the tag. They had some issues during the release
process, it seems.

https://github.com/rook/kubectl-rook-ceph/issues/415#issuecomment-3584831650

https://github.com/rook/kubectl-rook-ceph/compare/90b88c7773c405161cdacf8c820f940cd4022793...v0.9.5
---
 pkgs/by-name/ku/kubectl-rook-ceph/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ku/kubectl-rook-ceph/package.nix b/pkgs/by-name/ku/kubectl-rook-ceph/package.nix
index 95820d80d739..86ae33884db3 100644
--- a/pkgs/by-name/ku/kubectl-rook-ceph/package.nix
+++ b/pkgs/by-name/ku/kubectl-rook-ceph/package.nix
@@ -13,10 +13,10 @@ buildGoModule (finalAttrs: {
     owner = "rook";
     repo = "kubectl-rook-ceph";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LzPjvJ/IyaKjUYenq8Vi4oZktBdykH7Sz/RYRKqJQ4E=";
+    hash = "sha256-OYK86GamU4m9vJUINfRbpM5U6mbjI3P6aiUp3+RZvIA=";
   };
 
-  vendorHash = "sha256-t41z99kE3Ju473ZvFUVTM79sI5OFqBVpQfk1lgU+Apo=";
+  vendorHash = "sha256-D2WbLc6/FVm9YB7meWdJ5Of0WYBB+kKC2+AepdgwJAA=";
 
   postInstall = ''
     mv $out/bin/cmd $out/bin/kubectl-rook-ceph
