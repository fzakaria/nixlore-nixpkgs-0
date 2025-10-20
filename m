From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gocheat: 0.1.1 -> 1.1
Date: Mon, 20 Oct 2025 12:52:44 +0000
Message-ID: <453854.patch.1b07a959eb37@nixpkgs.nixlore.dev>
In-Reply-To: <453854@nixpkgs.nixlore.dev>
References: <453854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453854/commits/1b07a959eb375e26bcac7fde290bc67cd04b20f3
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
