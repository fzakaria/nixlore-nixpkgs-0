From: "zoonfafer" <zoonfafer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] container: 0.9.0 -> 0.10.0
Date: Thu, 12 Mar 2026 09:27:46 +0000
Message-ID: <499193.patch.eb6c5b87876f@nixpkgs.nixlore.dev>
In-Reply-To: <499193@nixpkgs.nixlore.dev>
References: <499193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499193/commits/eb6c5b87876fb4ada8b62c3de451359da60d6967
X-GitHub-Login: zoonfafer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/container/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/container/package.nix b/pkgs/by-name/co/container/package.nix
index 75166c26b4ab..c8fbec5e1d11 100644
--- a/pkgs/by-name/co/container/package.nix
+++ b/pkgs/by-name/co/container/package.nix
@@ -11,11 +11,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "container";
-  version = "0.9.0";
+  version = "0.10.0";
 
   src = fetchurl {
-    url = "https://github.com/apple/container/releases/download/${finalAttrs.version}/container-installer-signed.pkg";
-    hash = "sha256-6KQysR85bVzlDkTqFPAvffkP/O9EHJFrL6krY+lfWAE=";
+    url = "https://github.com/apple/container/releases/download/${finalAttrs.version}/container-${finalAttrs.version}-installer-signed.pkg";
+    hash = "sha256-xIHONVUk0DbDzdrH/SgeMXlNQGkL+aIfcy7z12+p/gg=";
   };
 
   nativeBuildInputs = [
