From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goupile: 3.12.8 -> 3.12.9
Date: Tue, 20 Oct 2026 14:42:02 +0000
Message-ID: <576433.patch.9cede8af2edf@nixpkgs.nixlore.dev>
In-Reply-To: <576433@nixpkgs.nixlore.dev>
References: <576433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576433/commits/9cede8af2edf1d0d2050a04610e91e47a9c10abd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goupile/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/goupile/package.nix b/pkgs/by-name/go/goupile/package.nix
index a5b9e67ccc2a..39ece9ce298c 100644
--- a/pkgs/by-name/go/goupile/package.nix
+++ b/pkgs/by-name/go/goupile/package.nix
@@ -27,14 +27,14 @@ let
 in
 stdenv'.mkDerivation (finalAttrs: {
   pname = "goupile";
-  version = "3.12.8";
+  version = "3.12.9";
 
   # https://github.com/Koromix/rygel/tags
   src = fetchFromGitHub {
     owner = "Koromix";
     repo = "rygel";
     tag = "goupile/${finalAttrs.version}";
-    hash = "sha256-mAC+s4JsKdulgP/YUI/6p8yZO9OKxqHBb3X98EJdQlI=";
+    hash = "sha256-VBphauxPRESpgzAyBAqScMq0fluvzgTbSAdfrdUV64w=";
   };
 
   nativeBuildInputs = [
