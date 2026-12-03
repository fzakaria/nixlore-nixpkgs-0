From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/42] vscode-extensions.ms-dotnettools.csharp: libz -> zlib
Date: Thu, 03 Dec 2026 15:32:01 +0000
Message-ID: <597089.patch.01ca37d7ca32@nixpkgs.nixlore.dev>
In-Reply-To: <597089@nixpkgs.nixlore.dev>
References: <597089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597089/commits/01ca37d7ca32ab59c6cd61f434eb3fba62c88751
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/ms-dotnettools.csharp/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/ms-dotnettools.csharp/default.nix b/pkgs/applications/editors/vscode/extensions/ms-dotnettools.csharp/default.nix
index e226a6cfca1e..c607d0b79f2b 100644
--- a/pkgs/applications/editors/vscode/extensions/ms-dotnettools.csharp/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/ms-dotnettools.csharp/default.nix
@@ -6,7 +6,7 @@
   autoPatchelfHook,
   icu,
   openssl,
-  libz,
+  zlib,
   glibc,
   libkrb5,
   coreutils,
@@ -63,7 +63,7 @@ vscode-utils.buildVscodeMarketplaceExtension {
     (lib.getLib glibc) # libgcc_s.so.1
     (lib.getLib icu) # libicui18n.so libicuuc.so
     (lib.getLib libkrb5) # libgssapi_krb5.so
-    (lib.getLib libz) # libz.so.1
+    (lib.getLib zlib) # libz.so.1
     (lib.getLib openssl) # libopenssl.so.3
     (lib.getLib stdenv.cc.cc) # libstdc++.so.6
   ];
