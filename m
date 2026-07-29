From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dockfmt: fix version
Date: Wed, 29 Jul 2026 02:32:54 +0000
Message-ID: <546927.patch.e34a8496f971@nixpkgs.nixlore.dev>
In-Reply-To: <546927@nixpkgs.nixlore.dev>
References: <546927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546927/commits/e34a8496f971e3d2f07cdcd9ebbd33265c746b50
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dockfmt/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/do/dockfmt/package.nix b/pkgs/by-name/do/dockfmt/package.nix
index 2e24a7a1d4b7..a98d29e93204 100644
--- a/pkgs/by-name/do/dockfmt/package.nix
+++ b/pkgs/by-name/do/dockfmt/package.nix
@@ -6,7 +6,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "dockfmt";
-  version = "unstable-2020-09-18";
+  version = "0.3.3-unstable-2020-09-17";
 
   # The latest released version doesn't support reading from stdin.
   src = fetchFromGitHub {
