From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ptcpdump: 0.37.1 -> 0.37.2
Date: Fri, 20 Nov 2026 23:57:06 +0000
Message-ID: <591078.patch.b8a92fab9abf@nixpkgs.nixlore.dev>
In-Reply-To: <591078@nixpkgs.nixlore.dev>
References: <591078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591078/commits/b8a92fab9abf074baa16e01310b476f4cbe8466d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pt/ptcpdump/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pt/ptcpdump/package.nix b/pkgs/by-name/pt/ptcpdump/package.nix
index 42c2b95fedfb..7420c97b88fa 100644
--- a/pkgs/by-name/pt/ptcpdump/package.nix
+++ b/pkgs/by-name/pt/ptcpdump/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "ptcpdump";
-  version = "0.37.1";
+  version = "0.37.2";
 
   src = fetchFromGitHub {
     owner = "mozillazg";
     repo = "ptcpdump";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-oLO7dYMWKv7uDt4UbtQtdsK1fny0O7Zfnb5QsmTMAA4=";
+    hash = "sha256-Q7uUEOfC4P/7KtHl2d8YI7GLZyCkI7ogTXuIj3i46WM=";
   };
 
   vendorHash = null;
