From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/85] fix: add unfree, etc
Date: Sun, 24 May 2026 16:40:24 +0000
Message-ID: <523674.patch.92b3c2f9df18@nixpkgs.nixlore.dev>
In-Reply-To: <523674@nixpkgs.nixlore.dev>
References: <523674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523674/commits/92b3c2f9df18813b0dd42ec0903467d78c88b151
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 xzar.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/xzar.sh b/xzar.sh
index 2ca72d2acb9c..e4368d246f86 100644
--- a/xzar.sh
+++ b/xzar.sh
@@ -5,7 +5,7 @@ upload() {
 }
 
 build() {
-  nix-build -A "$1"
+  NIXPKGS_ALLOW_UNFREE=1 NIXPKGS_ALLOW_INSECURE=1 nix-build -A "$1"
 }
 
 build openclaw
