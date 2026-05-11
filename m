From: "Ivy Pierlot" <ivyp@outlook.com.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] prettier: remove settings
Date: Mon, 11 May 2026 03:52:26 +0000
Message-ID: <518919.patch.e6486b9b6cdd@nixpkgs.nixlore.dev>
In-Reply-To: <518919@nixpkgs.nixlore.dev>
References: <518919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518919/commits/e6486b9b6cddef121635dc6be08176681bdbb4bf
X-GitHub-Login: auscyber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pr/prettier/pnpm-lock_prettier-oxc-wasm-parser.patch    | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/by-name/pr/prettier/pnpm-lock_prettier-oxc-wasm-parser.patch b/pkgs/by-name/pr/prettier/pnpm-lock_prettier-oxc-wasm-parser.patch
index 47369947c7d7..eb2197f9dbe5 100644
--- a/pkgs/by-name/pr/prettier/pnpm-lock_prettier-oxc-wasm-parser.patch
+++ b/pkgs/by-name/pr/prettier/pnpm-lock_prettier-oxc-wasm-parser.patch
@@ -1,12 +1,8 @@
 --- /dev/null	2026-05-11 13:04:22
 +++ ./pnpm-lock.yaml	2026-05-11 12:52:25
-@@ -0,0 +1,63 @@
+@@ -0,0 +1,59 @@
 +lockfileVersion: '9.0'
 +
-+settings:
-+  autoInstallPeers: true
-+  excludeLinksFromLockfile: false
-+
 +importers:
 +
 +  .:
