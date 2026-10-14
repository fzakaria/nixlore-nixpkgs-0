From: "Coca" <me@coca.codes>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] npins: add skopeo
Date: Wed, 14 Oct 2026 10:55:56 +0000
Message-ID: <573969.patch.2fd86fd98ccd@nixpkgs.nixlore.dev>
In-Reply-To: <573969@nixpkgs.nixlore.dev>
References: <573969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573969/commits/2fd86fd98ccd33ecacd7835505d9e776098164a2
X-GitHub-Login: Coca162
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/np/npins/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/np/npins/package.nix b/pkgs/by-name/np/npins/package.nix
index b6a91692924e..83932b021f5a 100644
--- a/pkgs/by-name/np/npins/package.nix
+++ b/pkgs/by-name/np/npins/package.nix
@@ -9,6 +9,7 @@
   # runtime dependencies
   nix-prefetch-git,
   nix-prefetch-docker,
+  skopeo,
   git, # for git ls-remote
 }:
 
@@ -16,6 +17,7 @@ let
   runtimePath = lib.makeBinPath [
     nix-prefetch-git
     nix-prefetch-docker
+    skopeo
     git
   ];
 in
