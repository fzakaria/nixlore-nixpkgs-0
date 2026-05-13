From: "n0099" <git@n0099.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] guile: set `meta.mainProgram`
Date: Wed, 13 May 2026 12:49:38 +0000
Message-ID: <519784.patch.fad1bd870d52@nixpkgs.nixlore.dev>
In-Reply-To: <519784@nixpkgs.nixlore.dev>
References: <519784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519784/commits/fad1bd870d529e9739978d06206156d64034da8e
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/guile/3.0.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/interpreters/guile/3.0.nix b/pkgs/development/interpreters/guile/3.0.nix
index d400a4059cec..beddf97c4dde 100644
--- a/pkgs/development/interpreters/guile/3.0.nix
+++ b/pkgs/development/interpreters/guile/3.0.nix
@@ -193,5 +193,6 @@ builder rec {
     license = lib.licenses.lgpl3Plus;
     maintainers = [ ];
     platforms = lib.platforms.all;
+    mainProgram = "guile";
   };
 }
