From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/77] typesense: drop `x86_64-darwin` from update script
Date: Sun, 12 Jul 2026 19:59:23 +0000
Message-ID: <541166.patch.8e6d436dac06@nixpkgs.nixlore.dev>
In-Reply-To: <541166@nixpkgs.nixlore.dev>
References: <541166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541166/commits/8e6d436dac0683bec00e5967b06db68af934e4a5
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/typesense/update.sh | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ty/typesense/update.sh b/pkgs/by-name/ty/typesense/update.sh
index 7d502bc63a74..a9700b9315eb 100755
--- a/pkgs/by-name/ty/typesense/update.sh
+++ b/pkgs/by-name/ty/typesense/update.sh
@@ -16,7 +16,6 @@ fi
 declare -A platforms=(
     [aarch64-linux]="linux-arm64"
     [aarch64-darwin]="darwin-arm64"
-    [x86_64-darwin]="darwin-amd64"
     [x86_64-linux]="linux-amd64"
 )
 
