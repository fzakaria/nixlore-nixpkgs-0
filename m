From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chromium-hsts-preload-list: 158.0.8122.1 -> 159.0.8145.1
Date: Thu, 05 Nov 2026 17:53:20 +0000
Message-ID: <583701.patch.f29649e4e615@nixpkgs.nixlore.dev>
In-Reply-To: <583701@nixpkgs.nixlore.dev>
References: <583701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583701/commits/f29649e4e615e697f57fd46a4cb11c637afebbfa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chromium-hsts-preload-list/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ch/chromium-hsts-preload-list/package.nix b/pkgs/by-name/ch/chromium-hsts-preload-list/package.nix
index 725ab40e2b67..c9a341615bdc 100644
--- a/pkgs/by-name/ch/chromium-hsts-preload-list/package.nix
+++ b/pkgs/by-name/ch/chromium-hsts-preload-list/package.nix
@@ -6,11 +6,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "chromium-hsts-preload-list";
-  version = "158.0.8122.1";
+  version = "159.0.8145.1";
 
   src = fetchurl {
     url = "https://raw.github.com/chromium/chromium/${finalAttrs.version}/net/http/transport_security_state_static.json";
-    hash = "sha256-0TIQfK2Ocd8F45sEKiOEPqHrpkj4IG9Cq1ngcOLSSGw=";
+    hash = "sha256-zXE0AIP2qIbW42TeSBp6uYlKZyTUPsvzSpziXUtOcqU=";
   };
 
   dontUnpack = true;
