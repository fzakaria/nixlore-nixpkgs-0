From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ptcpdump: 0.37.2 -> 0.38.0
Date: Tue, 01 Dec 2026 07:40:48 +0000
Message-ID: <595988.patch.2b10763afc27@nixpkgs.nixlore.dev>
In-Reply-To: <595988@nixpkgs.nixlore.dev>
References: <595988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595988/commits/2b10763afc27c296fc61c7290461c0ae2a1ed653
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pt/ptcpdump/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pt/ptcpdump/package.nix b/pkgs/by-name/pt/ptcpdump/package.nix
index 7420c97b88fa..e1b73eb61abe 100644
--- a/pkgs/by-name/pt/ptcpdump/package.nix
+++ b/pkgs/by-name/pt/ptcpdump/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "ptcpdump";
-  version = "0.37.2";
+  version = "0.38.0";
 
   src = fetchFromGitHub {
     owner = "mozillazg";
     repo = "ptcpdump";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Q7uUEOfC4P/7KtHl2d8YI7GLZyCkI7ogTXuIj3i46WM=";
+    hash = "sha256-ZcvOcDRYmBJCbUr+TXDWg1M7YkrIYES4dssM3wanZzk=";
   };
 
   vendorHash = null;
