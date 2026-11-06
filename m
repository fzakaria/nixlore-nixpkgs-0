From: "tiagoflopes" <tiagoflopes@ua.pt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] learnharness: 5.0.5 -> 6.0.1
Date: Fri, 06 Nov 2026 19:56:31 +0000
Message-ID: <584139.patch.ec57959f924e@nixpkgs.nixlore.dev>
In-Reply-To: <584139@nixpkgs.nixlore.dev>
References: <584139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584139/commits/ec57959f924e1f82e82f60ed5950304167be24a0
X-GitHub-Login: tiagoflopes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/learnharness/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/le/learnharness/package.nix b/pkgs/by-name/le/learnharness/package.nix
index 37f9dc2eb3e6..ab89722e7898 100644
--- a/pkgs/by-name/le/learnharness/package.nix
+++ b/pkgs/by-name/le/learnharness/package.nix
@@ -6,11 +6,11 @@
 
 appimageTools.wrapType2 rec {
   pname = "learnharness";
-  version = "0.5.0";
+  version = "0.6.1";
 
   src = fetchurl {
     url = "https://github.com/amosblomqvist/learnharness/releases/download/v${version}/LearnHarness-${version}-x86_64.AppImage";
-    hash = "sha256-tb2EmK1TyiqOtwgHNK8OxaquwbtqxV8kboUCnMumncM=";
+    hash = "sha256-uKAz63QhZ3iT2W5JiLMBU/3+T8bw3EVveUcWG7oEG5g=";
   };
 
   meta = with lib; {
