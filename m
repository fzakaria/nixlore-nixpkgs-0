From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 77/77] sprite: drop `x86_64-darwin` from update script
Date: Sun, 12 Jul 2026 20:00:00 +0000
Message-ID: <541166.patch.18378b98faa7@nixpkgs.nixlore.dev>
In-Reply-To: <541166@nixpkgs.nixlore.dev>
References: <541166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541166/commits/18378b98faa7f8770fe3b50ac430259fdb09c425
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/sprite/update.sh | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/sp/sprite/update.sh b/pkgs/by-name/sp/sprite/update.sh
index 91c2464ae641..26e37dd7c763 100755
--- a/pkgs/by-name/sp/sprite/update.sh
+++ b/pkgs/by-name/sp/sprite/update.sh
@@ -43,5 +43,4 @@ updateVersion "$latestVersion"
 
 updateHash "$latestVersion" x86_64-linux   linux-amd64
 updateHash "$latestVersion" aarch64-linux  linux-arm64
-updateHash "$latestVersion" x86_64-darwin  darwin-amd64
 updateHash "$latestVersion" aarch64-darwin darwin-arm64
