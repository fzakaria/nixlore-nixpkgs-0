From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] opentoonz: 1.7.1 -> 1.7.1.1
Date: Thu, 09 Oct 2025 20:29:51 +0000
Message-ID: <450433.patch.bfe3e58380c7@nixpkgs.nixlore.dev>
In-Reply-To: <450433@nixpkgs.nixlore.dev>
References: <450433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450433/commits/bfe3e58380c7ab25e0f5ec2dfd2e337b54bc2cea
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opentoonz/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/opentoonz/package.nix b/pkgs/by-name/op/opentoonz/package.nix
index bf02ff0c8914..978f0fa3ac1e 100644
--- a/pkgs/by-name/op/opentoonz/package.nix
+++ b/pkgs/by-name/op/opentoonz/package.nix
@@ -24,13 +24,13 @@
 }:
 let
   libtiff-ver = "4.0.3"; # The version in thirdparty/tiff-*
-  opentoonz-ver = "1.7.1";
+  opentoonz-ver = "1.7.1.1";
 
   src = fetchFromGitHub {
     owner = "opentoonz";
     repo = "opentoonz";
     rev = "v${opentoonz-ver}";
-    hash = "sha256-5iXOvh4QTv+G0fjEHU62u7QCee+jbvKhK0+fQXbdJis=";
+    hash = "sha256-tyRZoOBW2wJgNc0+J/LeQgOJUtQATkyA6KWLKkztujU=";
   };
 
   opentoonz-opencv = opencv.override {
