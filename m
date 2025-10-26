From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gocheat: 0.1.1 -> 1.1
Date: Sun, 26 Oct 2025 18:12:12 +0000
Message-ID: <455957.patch.15c19a147a5e@nixpkgs.nixlore.dev>
In-Reply-To: <455957@nixpkgs.nixlore.dev>
References: <455957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455957/commits/15c19a147a5e2cb01d3cc14c26a3a7e647edd763
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gocheat/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/gocheat/package.nix b/pkgs/by-name/go/gocheat/package.nix
index 2812b11318c7..cba54db2d111 100644
--- a/pkgs/by-name/go/gocheat/package.nix
+++ b/pkgs/by-name/go/gocheat/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "gocheat";
-  version = "0.1.1";
+  version = "1.1";
 
   src = fetchFromGitHub {
     owner = "Achno";
     repo = "gocheat";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9Xw1GVfqk0Se8pLx3vzqR+f9GgX4LDo/H3iq1fzoTRs=";
+    hash = "sha256-lG/WcFKD2xeQ0v/zJWB3XP9Hd5GgRyGiCkcC08a6oPg=";
   };
 
   vendorHash = "sha256-CByVf4+WWUlFGJcqt7aq5bHXiLMjdHTKvv6PQYEbLqc=";
