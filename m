From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] collada-dom: add iedame to maintainers
Date: Tue, 01 Dec 2026 19:14:40 +0000
Message-ID: <596225.patch.0a47f2f9758e@nixpkgs.nixlore.dev>
In-Reply-To: <596225@nixpkgs.nixlore.dev>
References: <596225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596225/commits/0a47f2f9758e885626a9e63043b3a34b15f52888
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/co/collada-dom/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/co/collada-dom/package.nix b/pkgs/by-name/co/collada-dom/package.nix
index 9a8afc29b1ed..e100b0c86b23 100644
--- a/pkgs/by-name/co/collada-dom/package.nix
+++ b/pkgs/by-name/co/collada-dom/package.nix
@@ -62,6 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
       sigmasquadron
       marius851000
       nim65s
+      iedame
     ];
     platforms = lib.platforms.all;
   };
