From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/21] kdePackages.kdsoap-ws-discovery-client: add darwin support
Date: Sat, 08 Aug 2026 20:22:35 +0000
Message-ID: <550592.patch.81ef48538e76@nixpkgs.nixlore.dev>
In-Reply-To: <550592@nixpkgs.nixlore.dev>
References: <550592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550592/commits/81ef48538e7626262e65cf548256e54ea8ebb65c
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/misc/kdsoap-ws-discovery-client/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/kde/misc/kdsoap-ws-discovery-client/default.nix b/pkgs/kde/misc/kdsoap-ws-discovery-client/default.nix
index d523ecb7d37c..a97905d7a5a8 100644
--- a/pkgs/kde/misc/kdsoap-ws-discovery-client/default.nix
+++ b/pkgs/kde/misc/kdsoap-ws-discovery-client/default.nix
@@ -16,4 +16,5 @@ mkKdeDerivation rec {
   extraNativeBuildInputs = [ doxygen ];
 
   meta.license = lib.licenses.gpl3Plus;
+  meta.platforms = lib.platforms.unix;
 }
