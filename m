From: "dbeley" <6568955+dbeley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ostree: 2025.2 -> 2025.7
Date: Sat, 24 Jan 2026 17:32:48 +0000
Message-ID: <483410.patch.8c892bf83e9d@nixpkgs.nixlore.dev>
In-Reply-To: <483410@nixpkgs.nixlore.dev>
References: <483410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483410/commits/8c892bf83e9db988ad7746263d9d4e8c952a3bc0
X-GitHub-Login: dbeley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/ostree/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/os/ostree/package.nix b/pkgs/by-name/os/ostree/package.nix
index df78665df501..f23dabf20bea 100644
--- a/pkgs/by-name/os/ostree/package.nix
+++ b/pkgs/by-name/os/ostree/package.nix
@@ -55,7 +55,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "ostree";
-  version = "2025.2";
+  version = "2025.7";
 
   outputs = [
     "out"
@@ -66,7 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://github.com/ostreedev/ostree/releases/download/v${finalAttrs.version}/libostree-${finalAttrs.version}.tar.xz";
-    hash = "sha256-8kSkCMkJmYp3jhJ/zCLBtQK00BPxXyaUj0fMcv/i7vQ=";
+    hash = "sha256-r40IC5WF5/0fq6jwIpZ+HCaK5i4g7PMu57NkweMHVws=";
   };
 
   patches = [
