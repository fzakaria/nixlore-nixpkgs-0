From: "Your Name" <you@example.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] faiss: enable C API by default
Date: Mon, 01 Dec 2025 00:30:53 +0000
Message-ID: <466688.patch.3cf6067b8662@nixpkgs.nixlore.dev>
In-Reply-To: <466688@nixpkgs.nixlore.dev>
References: <466688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466688/commits/3cf6067b8662b7fec2857279593f494058af00b6
X-GitHub-Login: SkamDart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/faiss/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fa/faiss/package.nix b/pkgs/by-name/fa/faiss/package.nix
index 4935c97199e2..68def4f27cfb 100644
--- a/pkgs/by-name/fa/faiss/package.nix
+++ b/pkgs/by-name/fa/faiss/package.nix
@@ -3,7 +3,7 @@
   config,
   fetchFromGitHub,
   stdenv,
-  capiSupport ? false,
+  capiSupport ? true,
   cmake,
   cudaPackages ? { },
   cudaSupport ? config.cudaSupport,
