From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] helmfile-wrapped: 1.1.9 -> 1.2.3
Date: Wed, 26 Nov 2025 09:56:33 +0000
Message-ID: <465206.patch.37524d8df4ab@nixpkgs.nixlore.dev>
In-Reply-To: <465206@nixpkgs.nixlore.dev>
References: <465206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465206/commits/37524d8df4ab0bfa5217eaa6c64025b5bd4d8200
X-GitHub-Login: r-ryantm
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
 
