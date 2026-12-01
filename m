From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 48/87] opence-unwrapped: 343 -> 410
Date: Tue, 01 Dec 2026 15:28:56 +0000
Message-ID: <596149.patch.0990ac7b34fa@nixpkgs.nixlore.dev>
In-Reply-To: <596149@nixpkgs.nixlore.dev>
References: <596149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596149/commits/0990ac7b34fa1c374d52f0c7ee2e07171a64c1a0
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opence-unwrapped/unwrapped.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/opence-unwrapped/unwrapped.nix b/pkgs/by-name/op/opence-unwrapped/unwrapped.nix
index e96d868c69ed..491536778135 100644
--- a/pkgs/by-name/op/opence-unwrapped/unwrapped.nix
+++ b/pkgs/by-name/op/opence-unwrapped/unwrapped.nix
@@ -12,7 +12,7 @@
 
 clangStdenv.mkDerivation (finalAttrs: {
   pname = "opence-unwrapped";
-  version = "343";
+  version = "410";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -23,7 +23,7 @@ clangStdenv.mkDerivation (finalAttrs: {
     owner = "OpenCommunityEdition";
     repo = "OpenCE";
     tag = "build-${finalAttrs.version}";
-    hash = "sha256-ifGbx52ru8p7fWM1nT0JNixFaNLDjyKdN1/XWgI1aeE=";
+    hash = "sha256-ZFQe5v/TvV459/+3/fnzQiKE8vvfdipKpQOwU7gKGFA=";
   };
 
   patches = [ ./extract-xiso.patch ];
