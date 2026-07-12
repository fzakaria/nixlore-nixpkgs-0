From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/77] pulumi-bin: drop `x86_64-darwin` from update script
Date: Sun, 12 Jul 2026 19:59:27 +0000
Message-ID: <541166.patch.ed10a04ad041@nixpkgs.nixlore.dev>
In-Reply-To: <541166@nixpkgs.nixlore.dev>
References: <541166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541166/commits/ed10a04ad041e710f447a99b3ff3f2aafc351b52
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/pulumi-bin/update.sh | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/pu/pulumi-bin/update.sh b/pkgs/by-name/pu/pulumi-bin/update.sh
index f71812135552..4da7ff0fc381 100755
--- a/pkgs/by-name/pu/pulumi-bin/update.sh
+++ b/pkgs/by-name/pu/pulumi-bin/update.sh
@@ -141,11 +141,6 @@ EOF
   genSrcs "linux" "amd64"
   echo "    ];"
 
-  echo "    x86_64-darwin = ["
-  genMainSrc "darwin" "x64"
-  genSrcs "darwin" "amd64"
-  echo "    ];"
-
   echo "    aarch64-linux = ["
   genMainSrc "linux" "arm64"
   genSrcs "linux" "arm64"
