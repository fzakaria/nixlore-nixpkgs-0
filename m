From: "81reap" <prayag.bhakar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] aws-ofi-nccl: add _81reap as maintainer
Date: Tue, 27 Oct 2026 21:51:15 +0000
Message-ID: <579809.patch.4ed82e826bff@nixpkgs.nixlore.dev>
In-Reply-To: <579809@nixpkgs.nixlore.dev>
References: <579809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579809/commits/4ed82e826bff143dfc1254fc5d917f780cf6d09b
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aws-ofi-nccl is a network plugin for NCCL, and I work on NCCL support in the CUDA package sets.
---
 pkgs/by-name/aw/aws-ofi-nccl/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/aw/aws-ofi-nccl/package.nix b/pkgs/by-name/aw/aws-ofi-nccl/package.nix
index e7fc9d28c66d..67d34bd3ff05 100644
--- a/pkgs/by-name/aw/aws-ofi-nccl/package.nix
+++ b/pkgs/by-name/aw/aws-ofi-nccl/package.nix
@@ -63,7 +63,10 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/aws/aws-ofi-nccl";
     changelog = "https://github.com/aws/aws-ofi-nccl/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ jlesquembre ];
+    maintainers = with lib.maintainers; [
+      _81reap
+      jlesquembre
+    ];
     platforms = lib.platforms.linux;
   };
 })
