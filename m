From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 46/77] clouddrive2: drop `x86_64-darwin` from update script
Date: Sun, 12 Jul 2026 19:59:29 +0000
Message-ID: <541166.patch.417d7af8488c@nixpkgs.nixlore.dev>
In-Reply-To: <541166@nixpkgs.nixlore.dev>
References: <541166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541166/commits/417d7af8488c6808421175d6a070ed273e6e0c0c
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clouddrive2/update.sh | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/cl/clouddrive2/update.sh b/pkgs/by-name/cl/clouddrive2/update.sh
index 200bb47700fe..1e121ba98260 100755
--- a/pkgs/by-name/cl/clouddrive2/update.sh
+++ b/pkgs/by-name/cl/clouddrive2/update.sh
@@ -15,7 +15,6 @@ fi
 for i in \
     "x86_64-linux linux-x86_64" \
     "aarch64-linux linux-aarch64" \
-    "x86_64-darwin macos-x86_64" \
     "aarch64-darwin macos-aarch64"; do
     set -- $i
     prefetch=$(nix-prefetch-url "https://github.com/cloud-fs/cloud-fs.github.io/releases/download/v$latestVersion/clouddrive-2-$2-$latestVersion.tgz")
