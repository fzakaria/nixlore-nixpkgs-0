From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] graphql-client: 0.15.0 -> 0.16.0
Date: Fri, 16 Jan 2026 00:58:05 +0000
Message-ID: <480543.patch.73f69a19c9eb@nixpkgs.nixlore.dev>
In-Reply-To: <480543@nixpkgs.nixlore.dev>
References: <480543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480543/commits/73f69a19c9eb120c636494b4fcde15f3a25f6369
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/graphql-client/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gr/graphql-client/package.nix b/pkgs/by-name/gr/graphql-client/package.nix
index a67e97b3fb78..b0b64eb4967a 100644
--- a/pkgs/by-name/gr/graphql-client/package.nix
+++ b/pkgs/by-name/gr/graphql-client/package.nix
@@ -8,15 +8,15 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "graphql-client";
-  version = "0.15.0";
+  version = "0.16.0";
 
   src = fetchCrate {
     inherit version;
     crateName = "graphql_client_cli";
-    hash = "sha256-kYznUgLe2hg8dOPJQVrl+zZQFAbiSkeHAgxiSiVsHoE=";
+    hash = "sha256-zWNarJDBSnZeFPQnF8nHOkFG8x0UDChi8l79OBNFA6A=";
   };
 
-  cargoHash = "sha256-Knet/xIBZwbKWQHSVWCGxS+2W1qBRvQqEHhak6wWr94=";
+  cargoHash = "sha256-LYRdK+wOoaJ/qkJoNC+enaqlMfeACDvNA1iyNEgTXCg=";
 
   nativeBuildInputs = [
     pkg-config
