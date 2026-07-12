From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/77] tabnine: drop `x86_64-darwin` from update script
Date: Sun, 12 Jul 2026 19:59:11 +0000
Message-ID: <541166.patch.c612c10cb838@nixpkgs.nixlore.dev>
In-Reply-To: <541166@nixpkgs.nixlore.dev>
References: <541166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541166/commits/c612c10cb838dbeff4eaaa42f195b297a3e1ac91
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tabnine/update.sh | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ta/tabnine/update.sh b/pkgs/by-name/ta/tabnine/update.sh
index 5269a027198b..928899327139 100755
--- a/pkgs/by-name/ta/tabnine/update.sh
+++ b/pkgs/by-name/ta/tabnine/update.sh
@@ -13,7 +13,6 @@ function prefetch-sri() {
 
 declare -A platforms=(
     [x86_64-unknown-linux-musl]="x86_64-linux"
-    [x86_64-apple-darwin]="x86_64-darwin"
     [aarch64-apple-darwin]="aarch64-darwin"
 )
 
