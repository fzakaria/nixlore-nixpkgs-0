From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/77] segger-jlink: drop `x86_64-darwin` from update script
Date: Sun, 12 Jul 2026 19:58:50 +0000
Message-ID: <541166.patch.b1edf5e60665@nixpkgs.nixlore.dev>
In-Reply-To: <541166@nixpkgs.nixlore.dev>
References: <541166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541166/commits/b1edf5e60665c42e5b97eccbcfcfd38a11fd19c3
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/segger-jlink/update.py | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/se/segger-jlink/update.py b/pkgs/by-name/se/segger-jlink/update.py
index 35e8586beb67..9768927006ed 100755
--- a/pkgs/by-name/se/segger-jlink/update.py
+++ b/pkgs/by-name/se/segger-jlink/update.py
@@ -18,7 +18,6 @@ ARCH_MAP = {
     'aarch64-linux': Arch(os='Linux', name='arm64', ext='tgz'),
     'armv7l-linux': Arch(os='Linux', name='arm', ext='tgz'),
     'aarch64-darwin': Arch(os='MacOSX', name='arm64', ext='pkg'),
-    'x86_64-darwin': Arch(os='MacOSX', name='x86_64', ext='pkg'),
 }
 
 
