From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kea: 3.0.2 -> 3.0.3
Date: Thu, 26 Mar 2026 02:06:39 +0000
Message-ID: <503564.patch.bfff27f3465e@nixpkgs.nixlore.dev>
In-Reply-To: <503564@nixpkgs.nixlore.dev>
References: <503564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503564/commits/bfff27f3465e7b65e9fb97e74ff7293bb5ba5d3f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.isc.org/isc-projects/kea/-/wikis/Release-Notes/release-notes-3.0.3

Fixes: CVE-2026-3608
(cherry picked from commit ec0cf586998067fd582e11da53503d3ef9a0a6ef)
---
 pkgs/by-name/ke/kea/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ke/kea/package.nix b/pkgs/by-name/ke/kea/package.nix
index c2017262a9e5..f5e47eee1949 100644
--- a/pkgs/by-name/ke/kea/package.nix
+++ b/pkgs/by-name/ke/kea/package.nix
@@ -29,11 +29,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "kea";
-  version = "3.0.2"; # only even minor versions are stable
+  version = "3.0.3"; # only even minor versions are stable
 
   src = fetchurl {
     url = "https://ftp.isc.org/isc/kea/${finalAttrs.version}/kea-${finalAttrs.version}.tar.xz";
-    hash = "sha256-KfTkT6SPYv4VFY0XQR4ANJYgMlDbezRZwsecCfN5pUE=";
+    hash = "sha256-CXAt2weLY36F3pI2y+3T+51698bnlwJsU4tFdIrU1jE=";
   };
 
   patches = [
