From: "Nyan" <graphical.target@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] numworks-udev-rules: fix update script
Date: Tue, 08 Dec 2026 17:41:16 +0000
Message-ID: <599502.patch.a2bf3bbc854c@nixpkgs.nixlore.dev>
In-Reply-To: <599502@nixpkgs.nixlore.dev>
References: <599502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599502/commits/a2bf3bbc854c2a117f098e1db0801dd345d9b8d7
X-GitHub-Login: NyanCatForEver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/numworks-udev-rules/update.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/nu/numworks-udev-rules/update.sh b/pkgs/by-name/nu/numworks-udev-rules/update.sh
index 3949f6fd8f41..c52f18d9ec72 100755
--- a/pkgs/by-name/nu/numworks-udev-rules/update.sh
+++ b/pkgs/by-name/nu/numworks-udev-rules/update.sh
@@ -1,3 +1,3 @@
 #!/bin/sh
 
-wget -O 50-numworks-calculator.rules "https://workshop.numworks.com/files/drivers/linux/50-numworks-calculator.rules"
+wget -O 50-numworks-calculator.rules "https://cdn.numworks.com/7f1677ec/50-numworks-calculator.rules"
