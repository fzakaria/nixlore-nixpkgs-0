From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] zammad: pin to ruby 3.4
Date: Wed, 03 Jun 2026 06:03:48 +0000
Message-ID: <527421.patch.4040e5cf48ba@nixpkgs.nixlore.dev>
In-Reply-To: <527421@nixpkgs.nixlore.dev>
References: <527421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527421/commits/4040e5cf48ba63960005eb1a49beac01ba522f61
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/za/zammad/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/za/zammad/package.nix b/pkgs/by-name/za/zammad/package.nix
index afe919ab1a8c..edb197e95615 100644
--- a/pkgs/by-name/za/zammad/package.nix
+++ b/pkgs/by-name/za/zammad/package.nix
@@ -8,7 +8,7 @@
   bundlerEnv,
   callPackage,
   procps,
-  ruby,
+  ruby_3_4,
   postgresql,
   jq,
   moreutils,
@@ -24,6 +24,7 @@
 let
   pname = "zammad";
   version = "7.2.2";
+  ruby = ruby_3_4;
 
   src = applyPatches {
     src = fetchFromGitHub (lib.importJSON ./source.json);
