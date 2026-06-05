From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] cpio: add `man` output
Date: Fri, 05 Jun 2026 03:45:04 +0000
Message-ID: <528207.patch.02eab0323312@nixpkgs.nixlore.dev>
In-Reply-To: <528207@nixpkgs.nixlore.dev>
References: <528207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528207/commits/02eab0323312d1f26741a15ee72f265bbd6f5ea0
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cp/cpio/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/cp/cpio/package.nix b/pkgs/by-name/cp/cpio/package.nix
index d53c81fe6919..e46918ca5595 100644
--- a/pkgs/by-name/cp/cpio/package.nix
+++ b/pkgs/by-name/cp/cpio/package.nix
@@ -23,6 +23,10 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ autoreconfHook ];
 
   separateDebugInfo = true;
+  outputs = [
+    "out"
+    "man"
+  ];
 
   # The code won't compile in c23 mode.
   # https://gcc.gnu.org/gcc-15/porting_to.html#c23-fn-decls-without-parameters
