From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] teleport_18: buildGo125Module -> buildGoModule
Date: Thu, 27 Aug 2026 19:19:19 +0000
Message-ID: <557134.patch.91fb157da091@nixpkgs.nixlore.dev>
In-Reply-To: <557134@nixpkgs.nixlore.dev>
References: <557134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557134/commits/91fb157da0910ea0faecf25f6c58f2ba41eac8e5
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

teleport_18 appears to build fine with this unpinned. originally pinned
in 3ef4dcf08700b97a17774c55bcd0336901559357.
---
 pkgs/by-name/te/teleport_18/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/teleport_18/package.nix b/pkgs/by-name/te/teleport_18/package.nix
index a691659160fa..c7a0698b7aab 100644
--- a/pkgs/by-name/te/teleport_18/package.nix
+++ b/pkgs/by-name/te/teleport_18/package.nix
@@ -1,6 +1,6 @@
 {
   buildTeleport,
-  buildGo125Module,
+  buildGoModule,
   wasm-bindgen-cli_0_2_122,
   withRdpClient ? true,
   extPatches ? [ ],
@@ -14,6 +14,6 @@ buildTeleport {
   cargoHash = "sha256-cjks+Gv4CdlqWaJFFeyFsIuc3KsE7A/1MEDQB36pTkk=";
 
   wasm-bindgen-cli = wasm-bindgen-cli_0_2_122;
-  buildGoModule = buildGo125Module;
+  buildGoModule = buildGoModule;
   inherit withRdpClient extPatches;
 }
