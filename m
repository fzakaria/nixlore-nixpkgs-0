From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghw: 0.22.0 -> 0.23.0
Date: Tue, 17 Feb 2026 08:04:11 +0000
Message-ID: <491323.patch.b5d9b3d8336e@nixpkgs.nixlore.dev>
In-Reply-To: <491323@nixpkgs.nixlore.dev>
References: <491323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491323/commits/b5d9b3d8336e795abf02492a239c37c1c122888c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/ghw/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gh/ghw/package.nix b/pkgs/by-name/gh/ghw/package.nix
index e3c0544bb948..3fc21704a0d1 100644
--- a/pkgs/by-name/gh/ghw/package.nix
+++ b/pkgs/by-name/gh/ghw/package.nix
@@ -6,13 +6,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "ghw";
-  version = "0.22.0";
+  version = "0.23.0";
 
   src = fetchFromGitHub {
     owner = "jaypipes";
     repo = "ghw";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-W3a6hKX8vsWe02uLUx9zIOmJiivIOa4Ja++iXVd8J3E=";
+    hash = "sha256-olMKS+Bb+YK43I23zvxCp9XFkknwvqXorrYVlVomL+o=";
   };
   vendorHash = "sha256-REgtByhTlYQ3XyYleWAcrCymIWtWmltjx21tr2mtF7k=";
 
