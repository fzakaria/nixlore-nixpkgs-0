From: "Tol Wassman" <tol@tol.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefox-beta-unwrapped: 153.0b13 -> 154.0b1
Date: Thu, 23 Jul 2026 22:02:41 +0000
Message-ID: <545049.patch.9e95daf299eb@nixpkgs.nixlore.dev>
In-Reply-To: <545049@nixpkgs.nixlore.dev>
References: <545049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545049/commits/9e95daf299eb43606dbbbec62b93b6e5bfbf0944
X-GitHub-Login: twassman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/firefox/packages/firefox-beta.nix     | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/packages/firefox-beta.nix b/pkgs/applications/networking/browsers/firefox/packages/firefox-beta.nix
index 83fb6538eb5b..7bf75db37f5d 100644
--- a/pkgs/applications/networking/browsers/firefox/packages/firefox-beta.nix
+++ b/pkgs/applications/networking/browsers/firefox/packages/firefox-beta.nix
@@ -10,11 +10,11 @@
 buildMozillaMach rec {
   pname = "firefox-beta";
   binaryName = "firefox-beta";
-  version = "153.0b13";
+  version = "154.0b1";
   applicationName = "Firefox Beta";
   src = fetchurl {
     url = "mirror://mozilla/firefox/releases/${version}/source/firefox-${version}.source.tar.xz";
-    sha512 = "fecfb1837d1907d54ed52bc40113804b6637352c2cbe6eb906f950d7749cbece32446b42c392102fa9e16591949619237dc2dbeb13bec18697ddd42e9ce8d4dd";
+    sha512 = "1139638ee19ddd3a91c94c3bf256e80304f098a7ca3b016ba43c3d490588d5ab79d9a7c50988c3b04269f1a7832e02a556b194cd86a77c4eaefa61a9b152bdf2";
   };
 
   meta = {
