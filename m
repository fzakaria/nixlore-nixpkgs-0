From: "Nico Felbinger" <26925347+felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ifstate: fix docs dependencies
Date: Tue, 16 Dec 2025 05:37:59 +0000
Message-ID: <471256.patch.5ddf2c86d237@nixpkgs.nixlore.dev>
In-Reply-To: <471256@nixpkgs.nixlore.dev>
References: <471256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471256/commits/5ddf2c86d2376bb6d6116132a7455d4bc0a4aafa
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 381ffd4946e61371d5c9e5d970343850ff99edf1)
---
 pkgs/by-name/if/ifstate/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/if/ifstate/package.nix b/pkgs/by-name/if/ifstate/package.nix
index 467b0485346b..49c858bceb08 100644
--- a/pkgs/by-name/if/ifstate/package.nix
+++ b/pkgs/by-name/if/ifstate/package.nix
@@ -33,7 +33,9 @@ let
       (
         [
           mkdocs-material
+          mike
           mkdocs-glightbox
+          mkdocs-macros-plugin
           mkdocs-minify-plugin
         ]
         ++ mkdocs-material.optional-dependencies.imaging
