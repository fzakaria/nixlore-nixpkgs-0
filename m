From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] replace: add me-and as maintainer
Date: Wed, 09 Dec 2026 20:18:39 +0000
Message-ID: <600007.patch.084056fa7c36@nixpkgs.nixlore.dev>
In-Reply-To: <600007@nixpkgs.nixlore.dev>
References: <600007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600007/commits/084056fa7c36b54f4f50cb4db352240f08fb7998
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/replace/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/re/replace/package.nix b/pkgs/by-name/re/replace/package.nix
index 7c5ba0f90823..4c7aa605294c 100644
--- a/pkgs/by-name/re/replace/package.nix
+++ b/pkgs/by-name/re/replace/package.nix
@@ -37,6 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Tool to replace verbatim strings";
     homepage = "https://replace.richardlloyd.org.uk/";
     mainProgram = "replace-literal";
+    maintainers = [ lib.maintainers.me-and ];
     platforms = lib.platforms.unix;
     license = lib.licenses.unfree;
   };
