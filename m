From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] moospace: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:17:41 +0000
Message-ID: <600695.patch.225a28094980@nixpkgs.nixlore.dev>
In-Reply-To: <600695@nixpkgs.nixlore.dev>
References: <600695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600695/commits/225a280949800174ace626b0e78280c903b729e2
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/moospace/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mo/moospace/package.nix b/pkgs/by-name/mo/moospace/package.nix
index b32da0adfd16..8d05a422fd0d 100644
--- a/pkgs/by-name/mo/moospace/package.nix
+++ b/pkgs/by-name/mo/moospace/package.nix
@@ -16,7 +16,10 @@ stdenv.mkDerivation {
     sha256 = "10vsbddf6d7i06040850v8xkmqh3bqawczs29kfgakair809wqxl";
   };
 
-  buildInputs = [
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
     faust2jaqt
     faust2lv2
   ];
