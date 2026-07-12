From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/77] google-cloud-sdk: drop `x86_64-darwin` from update script
Date: Sun, 12 Jul 2026 19:59:10 +0000
Message-ID: <541166.patch.faa77940a8a8@nixpkgs.nixlore.dev>
In-Reply-To: <541166@nixpkgs.nixlore.dev>
References: <541166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541166/commits/faa77940a8a844356aadc8cd3ebc18bb7927218b
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/google-cloud-sdk/update.sh | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/go/google-cloud-sdk/update.sh b/pkgs/by-name/go/google-cloud-sdk/update.sh
index e8f3caf832f8..aea218cc1f87 100755
--- a/pkgs/by-name/go/google-cloud-sdk/update.sh
+++ b/pkgs/by-name/go/google-cloud-sdk/update.sh
@@ -30,9 +30,6 @@ EOF
     echo -n "    x86_64-linux ="
     genMainSrc "linux" "x86_64"
 
-    echo -n "    x86_64-darwin ="
-    genMainSrc "darwin" "x86_64"
-
     echo -n "    aarch64-linux ="
     genMainSrc "linux" "arm"
 
