From: "Alexandru Nechita" <alexandru.italia32@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] tidal-hifi: add alexandru0-dev as maintainer
Date: Wed, 25 Nov 2026 11:37:32 +0000
Message-ID: <593010.patch.9d9b9977ad3f@nixpkgs.nixlore.dev>
In-Reply-To: <593010@nixpkgs.nixlore.dev>
References: <593010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593010/commits/9d9b9977ad3f747f28bee85ae7b33f53ec59ccc9
X-GitHub-Login: alexandru0-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tidal-hifi/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ti/tidal-hifi/package.nix b/pkgs/by-name/ti/tidal-hifi/package.nix
index 14ee26ca61f0..5df453263136 100644
--- a/pkgs/by-name/ti/tidal-hifi/package.nix
+++ b/pkgs/by-name/ti/tidal-hifi/package.nix
@@ -234,6 +234,7 @@ buildNpmPackage (finalAttrs: {
     homepage = "https://github.com/Mastermindzh/tidal-hifi";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
+      alexandru0-dev
       gerg-l
       spikespaz
     ];
