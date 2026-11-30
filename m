From: "Justin Chen" <42143810+StarryReverie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lx-music-desktop: enable __structuredAttrs and strictDeps
Date: Mon, 30 Nov 2026 09:07:56 +0000
Message-ID: <595475.patch.c3420174c337@nixpkgs.nixlore.dev>
In-Reply-To: <595475@nixpkgs.nixlore.dev>
References: <595475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595475/commits/c3420174c337a067da08d9ce9f3686759813532c
X-GitHub-Login: StarryReverie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lx/lx-music-desktop/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/lx/lx-music-desktop/package.nix b/pkgs/by-name/lx/lx-music-desktop/package.nix
index ee950123328f..4bfa3a4dc37e 100644
--- a/pkgs/by-name/lx/lx-music-desktop/package.nix
+++ b/pkgs/by-name/lx/lx-music-desktop/package.nix
@@ -21,6 +21,9 @@ buildNpmPackage (finalAttrs: {
   pname = "lx-music-desktop";
   version = "2.12.7";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "lyswhut";
     repo = "lx-music-desktop";
