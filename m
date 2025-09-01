From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] mangayomi: 0.6.65 -> 0.6.70
Date: Mon, 01 Sep 2025 03:08:59 +0000
Message-ID: <439054.patch.bcb902868710@nixpkgs.nixlore.dev>
In-Reply-To: <439054@nixpkgs.nixlore.dev>
References: <439054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439054/commits/bcb9028687104fe8f107a6a14516aa5fff47287c
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/kodjodevf/mangayomi/releases/tag/v0.6.70
---
 pkgs/by-name/ma/mangayomi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/mangayomi/package.nix b/pkgs/by-name/ma/mangayomi/package.nix
index f2cb10a382b7..eb6b04d48007 100644
--- a/pkgs/by-name/ma/mangayomi/package.nix
+++ b/pkgs/by-name/ma/mangayomi/package.nix
@@ -14,13 +14,13 @@
 
 let
   pname = "mangayomi";
-  version = "0.6.65";
+  version = "0.6.70";
 
   src = fetchFromGitHub {
     owner = "kodjodevf";
     repo = "mangayomi";
     tag = "v${version}";
-    hash = "sha256-7vsSB3N2Hok8peiVJzRv781MAvYYMSVrhkWxUwtBwBM=";
+    hash = "sha256-XWa5jEIQWmApbXNu8AgKt6Af9S1ZrsyaFET07FVn7Rc=";
   };
 
   metaCommon = {
