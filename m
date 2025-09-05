From: "rczb" <rc-zb@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rime-wanxiang: correct description
Date: Fri, 05 Sep 2025 12:04:27 +0000
Message-ID: <440404.patch.0fd6f799b975@nixpkgs.nixlore.dev>
In-Reply-To: <440404@nixpkgs.nixlore.dev>
References: <440404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440404/commits/0fd6f799b975a34ecd86fbc82bec58c03153ef12
X-GitHub-Login: rc-zb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/rime-wanxiang/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ri/rime-wanxiang/package.nix b/pkgs/by-name/ri/rime-wanxiang/package.nix
index c01ee22ee0d9..6eb8b7411401 100644
--- a/pkgs/by-name/ri/rime-wanxiang/package.nix
+++ b/pkgs/by-name/ri/rime-wanxiang/package.nix
@@ -32,13 +32,16 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    description = "Feature-rich pinyin schema for Rime, basic edition";
+    description = "Feature-rich pinyin schema for Rime";
     longDescription = ''
-      万象拼音基础版 is a basic quanpin and shuangpin input schema for Rime based on
+      万象拼音 is a quanpin and shuangpin input schema for Rime based on
       [万象 dictionaries and grammar models](https://github.com/amzxyz/RIME-LMDG),
       supporting traditional shuangpin as well as tonal schemata such as 自然龙 and
       龙码.
 
+      This package is built from the upstream repository snapshots, and includes
+      all the auxiliary encodings.
+
       The schema requires to work the grammar model `wanxiang-lts-zh-hans.gram`.
       However, this file is
       [released](https://github.com/amzxyz/RIME-LMDG/releases/tag/LTS) by
