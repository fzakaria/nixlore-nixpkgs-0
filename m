From: "zoonfafer" <zoonfafer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] container: 0.9.0 -> 0.11.0
Date: Fri, 10 Apr 2026 18:02:59 +0000
Message-ID: <508701.patch.c42510ea4f93@nixpkgs.nixlore.dev>
In-Reply-To: <508701@nixpkgs.nixlore.dev>
References: <508701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508701/commits/c42510ea4f933ea2e4e8f044553c980904d8a7ae
X-GitHub-Login: zoonfafer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/container/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/container/package.nix b/pkgs/by-name/co/container/package.nix
index 75166c26b4ab..719438ed3dbd 100644
--- a/pkgs/by-name/co/container/package.nix
+++ b/pkgs/by-name/co/container/package.nix
@@ -11,11 +11,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "container";
-  version = "0.9.0";
+  version = "0.11.0";
 
   src = fetchurl {
-    url = "https://github.com/apple/container/releases/download/${finalAttrs.version}/container-installer-signed.pkg";
-    hash = "sha256-6KQysR85bVzlDkTqFPAvffkP/O9EHJFrL6krY+lfWAE=";
+    url = "https://github.com/apple/container/releases/download/${finalAttrs.version}/container-${finalAttrs.version}-installer-signed.pkg";
+    hash = "sha256-kGNqRgOmaeurQZuuHh2dMijAFWxJAiY8ksGdBQMPQEo=";
   };
 
   nativeBuildInputs = [
