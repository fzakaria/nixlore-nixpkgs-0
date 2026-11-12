From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] gwyddion: set meta.mainProgram explicitly
Date: Thu, 12 Nov 2026 11:09:19 +0000
Message-ID: <587132.patch.6b5e6dbe920c@nixpkgs.nixlore.dev>
In-Reply-To: <587132@nixpkgs.nixlore.dev>
References: <587132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587132/commits/6b5e6dbe920cce9ca515e883cc4da8f937e52546
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gw/gwyddion/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gw/gwyddion/package.nix b/pkgs/by-name/gw/gwyddion/package.nix
index 079041a94875..83eb31e6b0e0 100644
--- a/pkgs/by-name/gw/gwyddion/package.nix
+++ b/pkgs/by-name/gw/gwyddion/package.nix
@@ -90,5 +90,6 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     # never built on aarch64-darwin since first introduction in nixpkgs
     broken = stdenv.hostPlatform.isDarwin;
+    mainProgram = "gwyddion";
   };
 })
