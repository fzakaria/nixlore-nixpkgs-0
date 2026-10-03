From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.kirigami-app-components: 1.0.2 -> 1.1.0
Date: Sat, 03 Oct 2026 01:20:26 +0000
Message-ID: <569633.patch.e9160deb4632@nixpkgs.nixlore.dev>
In-Reply-To: <569633@nixpkgs.nixlore.dev>
References: <569633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569633/commits/e9160deb46327eb8ff444679085c96a181c37201
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/misc/kirigami-app-components/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/kde/misc/kirigami-app-components/default.nix b/pkgs/kde/misc/kirigami-app-components/default.nix
index 6b64d4082d9d..a4719a7775bd 100644
--- a/pkgs/kde/misc/kirigami-app-components/default.nix
+++ b/pkgs/kde/misc/kirigami-app-components/default.nix
@@ -5,11 +5,11 @@
 }:
 mkKdeDerivation rec {
   pname = "kirigami-app-components";
-  version = "1.0.2";
+  version = "1.1.0";
 
   src = fetchurl {
     url = "mirror://kde/stable/kirigami-app-components/kirigami-app-components-${version}.tar.xz";
-    hash = "sha256-a/2eCjpLfRdQXww8DDlWKBZZc7b0zx5Keh8zQoc7RNA=";
+    hash = "sha256-+D+S7Pq4n6i3WGfEfCkfFhnho5cK/DBDezN0qnX2Uw8=";
   };
 
   meta.license = with lib.licenses; [
