From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rt-tests: 2.10 -> 2.11
Date: Wed, 23 Sep 2026 00:43:56 +0000
Message-ID: <566052.patch.2f5d8c3076f8@nixpkgs.nixlore.dev>
In-Reply-To: <566052@nixpkgs.nixlore.dev>
References: <566052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566052/commits/2f5d8c3076f864361af1a824bc54a19d9104f9e3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rt/rt-tests/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/rt/rt-tests/package.nix b/pkgs/by-name/rt/rt-tests/package.nix
index fb7008dcacc0..2de206fd8eee 100644
--- a/pkgs/by-name/rt/rt-tests/package.nix
+++ b/pkgs/by-name/rt/rt-tests/package.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rt-tests";
-  version = "2.10";
+  version = "2.11";
 
   src = fetchurl {
     url = "https://git.kernel.org/pub/scm/utils/rt-tests/rt-tests.git/snapshot/rt-tests-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-LHlihC7otuP/yXXiZ0XdQ4gSpyGKX6qVvGoouWq7CyM=";
+    sha256 = "sha256-AXQt8UueTZ86SN0I/owVhgx6siAFV13ph+ZJww9kXVU=";
   };
 
   env.NIX_CFLAGS_COMPILE = "-Wno-error=format-overflow";
