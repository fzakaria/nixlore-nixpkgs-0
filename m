From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] makemkv: 1.18.4 -> 2.0.0
Date: Tue, 29 Sep 2026 18:55:18 +0000
Message-ID: <568348.patch.99bf2b0fade9@nixpkgs.nixlore.dev>
In-Reply-To: <568348@nixpkgs.nixlore.dev>
References: <568348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568348/commits/99bf2b0fade95e83574d626458690d8e9b2efb4d
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/makemkv/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/makemkv/package.nix b/pkgs/by-name/ma/makemkv/package.nix
index c46d40c2cbcc..ca3e11562901 100644
--- a/pkgs/by-name/ma/makemkv/package.nix
+++ b/pkgs/by-name/ma/makemkv/package.nix
@@ -27,19 +27,19 @@ stdenv.mkDerivation (
         "https://www.makemkv.com/download/makemkv-bin-${version}.tar.gz"
         "https://www.makemkv.com/download/old/makemkv-bin-${version}.tar.gz"
       ];
-      hash = "sha256-zuVt4LqlUxq+0WvYYnQtMI13K0q02uFu6GW/dPBKFgg=";
+      hash = "sha256-8SZedIdaGG79+7vsdFmmTpaQM1FeU8vE2AXwo3TwoSQ=";
     };
     srcs.oss = fetchurl {
       urls = [
         "https://www.makemkv.com/download/makemkv-oss-${version}.tar.gz"
         "https://www.makemkv.com/download/old/makemkv-oss-${version}.tar.gz"
       ];
-      hash = "sha256-hZAGNkjULsKpWLdFc9cCLw9MM05OT+fdU7cMbnSLpFM=";
+      hash = "sha256-Q1MWstIZ60jIgFJlV63dB2tfXm3lFxQkx2UfnKyVsWE=";
     };
   in
   {
     pname = "makemkv";
-    version = "1.18.4";
+    version = "2.0.0";
 
     srcs = lib.attrValues finalAttrs.passthru.srcs;
     sourceRoot = "makemkv-oss-${version}";
