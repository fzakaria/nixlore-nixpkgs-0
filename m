From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/77] rar: drop `x86_64-darwin` from update script
Date: Sun, 12 Jul 2026 19:59:25 +0000
Message-ID: <541166.patch.babd6e72fd5e@nixpkgs.nixlore.dev>
In-Reply-To: <541166@nixpkgs.nixlore.dev>
References: <541166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541166/commits/babd6e72fd5e7f352020c8f5f5bc3bfb77b57294
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rar/update.sh | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ra/rar/update.sh b/pkgs/by-name/ra/rar/update.sh
index 2ac315343d48..edd36684131c 100755
--- a/pkgs/by-name/ra/rar/update.sh
+++ b/pkgs/by-name/ra/rar/update.sh
@@ -72,6 +72,5 @@ fi
 
 updateHash "$latestVersion" x64 linux x86_64-linux
 updateHash "$latestVersion" arm macos aarch64-darwin
-updateHash "$latestVersion" x64 macos x86_64-darwin
 
 updateVersion "$latestVersion"
