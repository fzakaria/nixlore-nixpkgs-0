From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amf-headers: update broken hash
Date: Thu, 05 Nov 2026 02:23:13 +0000
Message-ID: <583431.patch.d799053ac60d@nixpkgs.nixlore.dev>
In-Reply-To: <583431@nixpkgs.nixlore.dev>
References: <583431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583431/commits/d799053ac60d8fddbbe0060e824970ada953d729
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amf-headers/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/am/amf-headers/package.nix b/pkgs/by-name/am/amf-headers/package.nix
index ae5184717898..b4ce217cc927 100644
--- a/pkgs/by-name/am/amf-headers/package.nix
+++ b/pkgs/by-name/am/amf-headers/package.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "GPUOpen-LibrariesAndSDKs";
     repo = "AMF";
     tag = "v${finalAttrs.version}";
-    sha256 = "sha256-DykkYTMfCkXUmq3kM/z0jA6027yAlezsc4KBcKGvlOc=";
+    hash = "sha256-A2zO8XE8ndMzjSlbM1QWOvrhFOzfO6x9JTjMVtW2h/g=";
     sparseCheckout = [ "amf/public/include" ];
   };
 
