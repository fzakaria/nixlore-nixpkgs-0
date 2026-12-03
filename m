From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/42] vscode-extensions.ms-dotnettools.csdevkit: libz -> zlib
Date: Thu, 03 Dec 2026 15:32:00 +0000
Message-ID: <597089.patch.4d2aa9af0e54@nixpkgs.nixlore.dev>
In-Reply-To: <597089@nixpkgs.nixlore.dev>
References: <597089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597089/commits/4d2aa9af0e54ba7b247d319f682aefa162b16748
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/ms-dotnettools.csdevkit/default.nix     | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/ms-dotnettools.csdevkit/default.nix b/pkgs/applications/editors/vscode/extensions/ms-dotnettools.csdevkit/default.nix
index 96eeea294b2d..f9341d332eb6 100644
--- a/pkgs/applications/editors/vscode/extensions/ms-dotnettools.csdevkit/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/ms-dotnettools.csdevkit/default.nix
@@ -5,7 +5,7 @@
   autoPatchelfHook,
   icu,
   openssl,
-  libz,
+  zlib,
   glibc,
   libxml2,
   libkrb5,
@@ -48,7 +48,7 @@ vscode-utils.buildVscodeMarketplaceExtension {
     (lib.getLib icu) # libicui18n.so libicuuc.so
     (lib.getLib libkrb5) # libgssapi_krb5.so
     (lib.getLib libxml2) # libxml2.so.2
-    (lib.getLib libz) # libz.so.1
+    (lib.getLib zlib) # libz.so.1
     (lib.getLib openssl) # libopenssl.so.3
     (lib.getLib stdenv.cc.cc) # libstdc++.so.6
   ];
