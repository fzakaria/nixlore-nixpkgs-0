From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] autenticacao-gov-pt-bin: 3.14.0 -> 3.15.0
Date: Fri, 02 Oct 2026 22:50:04 +0000
Message-ID: <569608.patch.dbed9a4c47a9@nixpkgs.nixlore.dev>
In-Reply-To: <569608@nixpkgs.nixlore.dev>
References: <569608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569608/commits/dbed9a4c47a964a50a70036628e5e52add30ee3c
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/autenticacao-gov-pt-bin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/au/autenticacao-gov-pt-bin/package.nix b/pkgs/by-name/au/autenticacao-gov-pt-bin/package.nix
index 527bc9cd43b6..ed7904ffd45f 100644
--- a/pkgs/by-name/au/autenticacao-gov-pt-bin/package.nix
+++ b/pkgs/by-name/au/autenticacao-gov-pt-bin/package.nix
@@ -51,11 +51,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "autenticacao-gov-pt-bin";
-  version = "3.14.0";
+  version = "3.15.0";
 
   src = fetchurl {
     url = "https://github.com/amagovpt/autenticacao.gov/releases/download/v${finalAttrs.version}/pteid-mw-${finalAttrs.version}.flatpak";
-    hash = "sha256-eOUW3sWG8ujihqNuTvYbwzQh9sP5nS4YxL2kHngQ/V0=";
+    hash = "sha256-Npbu1ZL+YW40jWbbLDnZ6gkhm+nHwBAQMCwHFOU03Ok=";
   };
 
   dontConfigure = true;
