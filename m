From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/32] llvmPackages.lldb: enable structuredAttrs
Date: Sat, 15 Aug 2026 20:48:44 +0000
Message-ID: <553112.patch.fd4541deccb8@nixpkgs.nixlore.dev>
In-Reply-To: <553112@nixpkgs.nixlore.dev>
References: <553112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553112/commits/fd4541deccb8be5ce13388bf38d40b835f6c9829
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/common/lldb/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/llvm/common/lldb/default.nix b/pkgs/development/compilers/llvm/common/lldb/default.nix
index fdd8ccf0914f..26c56ad96d78 100644
--- a/pkgs/development/compilers/llvm/common/lldb/default.nix
+++ b/pkgs/development/compilers/llvm/common/lldb/default.nix
@@ -181,6 +181,8 @@ stdenv.mkDerivation (
     passthru.vscodeExtPublisher = "llvm";
     passthru.vscodeExtUniqueId = "llvm-org.${vscodeExt.name}-${vscodeExt.version}";
 
+    __structuredAttrs = true;
+
     meta = llvm_meta // {
       homepage = "https://lldb.llvm.org/";
       description = "Next-generation high-performance debugger";
