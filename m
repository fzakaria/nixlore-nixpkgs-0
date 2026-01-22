From: "Shane Starcher" <shane.starcher@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] helmfile: 1.1.9 -> 1.2.3
Date: Thu, 22 Jan 2026 15:35:54 +0000
Message-ID: <482717.patch.ba62d3486f5b@nixpkgs.nixlore.dev>
In-Reply-To: <482717@nixpkgs.nixlore.dev>
References: <482717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482717/commits/ba62d3486f5bd1e051f08f70c254ce84a5a2d161
X-GitHub-Login: sstarcher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/helmfile/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/he/helmfile/package.nix b/pkgs/by-name/he/helmfile/package.nix
index 74e6df4729b8..1299d35ff9c7 100644
--- a/pkgs/by-name/he/helmfile/package.nix
+++ b/pkgs/by-name/he/helmfile/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule rec {
   pname = "helmfile";
-  version = "1.1.9";
+  version = "1.2.3";
 
   src = fetchFromGitHub {
     owner = "helmfile";
     repo = "helmfile";
     rev = "v${version}";
-    hash = "sha256-WatJSiNi/rUaoBGgIdRjczpMiXAwRQ21ck/ATVKyZe0=";
+    hash = "sha256-TRazs9+pKA5sbzwhBZGuIdMguUL1gpQ4+0PVioRQPik=";
   };
 
-  vendorHash = "sha256-HTs176YgrQX8s+IrOqV4BQVZfhhFkNp+T3HbmmBFdTg=";
+  vendorHash = "sha256-zb4qzLIAXjUD2BCFfJcgqTBWesj4GkT71lhpgeBsn/s=";
 
   proxyVendor = true; # darwin/linux hash mismatch
 
