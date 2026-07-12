From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/77] legends-of-equestria: drop `x86_64-darwin` from update script
Date: Sun, 12 Jul 2026 19:59:19 +0000
Message-ID: <541166.patch.794000a761d2@nixpkgs.nixlore.dev>
In-Reply-To: <541166@nixpkgs.nixlore.dev>
References: <541166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541166/commits/794000a761d288aa27f95178c2ec34bcc0a6536e
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/legends-of-equestria/update.sh | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/le/legends-of-equestria/update.sh b/pkgs/by-name/le/legends-of-equestria/update.sh
index 1035b733a8da..b3ac969539e1 100755
--- a/pkgs/by-name/le/legends-of-equestria/update.sh
+++ b/pkgs/by-name/le/legends-of-equestria/update.sh
@@ -60,5 +60,4 @@ applyUpdate() {
 }
 
 applyUpdate x86_64-linux Linux
-applyUpdate x86_64-darwin macOS
 applyUpdate aarch64-darwin "macOS arm64"
