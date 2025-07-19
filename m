From: "Tobias Mayer" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cctools: adjust version string to upstream build
Date: Sat, 19 Jul 2025 06:13:59 +0000
Message-ID: <426586.patch.af09e3de7dbb@nixpkgs.nixlore.dev>
In-Reply-To: <426586@nixpkgs.nixlore.dev>
References: <426586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426586/commits/af09e3de7dbba1a3c3b33bebfe0af52b010b2d14
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cc/cctools/meson.build | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cc/cctools/meson.build b/pkgs/by-name/cc/cctools/meson.build
index bfb4f06285d7..dfe412800ff4 100644
--- a/pkgs/by-name/cc/cctools/meson.build
+++ b/pkgs/by-name/cc/cctools/meson.build
@@ -12,7 +12,7 @@ project(
             '-DCCTB_PROJECT=cctools',
             '-DCCTB_PROJVERS=cctools-@version@',
             '-DCCTB_VERSION=@version@',
-            '-DCURRENT_PROJECT_VERSION="@version@"',
+            '-DCURRENT_PROJECT_VERSION=cctools-@version@',
             '-DCODEDIRECTORY_SUPPORT',
             '-DLTO_SUPPORT',
         ],
