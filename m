From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] graphql-client: 0.13.0 -> 0.15.0
Date: Tue, 09 Dec 2025 00:02:59 +0000
Message-ID: <469124.patch.2f6f94645945@nixpkgs.nixlore.dev>
In-Reply-To: <469124@nixpkgs.nixlore.dev>
References: <469124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469124/commits/2f6f946459455d7c5436a03248144e7cb1b9d55b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/graphql-client/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gr/graphql-client/package.nix b/pkgs/by-name/gr/graphql-client/package.nix
index 950e099493ee..8adf9c39e05b 100644
--- a/pkgs/by-name/gr/graphql-client/package.nix
+++ b/pkgs/by-name/gr/graphql-client/package.nix
@@ -8,15 +8,15 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "graphql-client";
-  version = "0.13.0";
+  version = "0.15.0";
 
   src = fetchCrate {
     inherit version;
     crateName = "graphql_client_cli";
-    hash = "sha256-eQ+7Ru3au/rDQZtwFDXYyybqC5uFtNBs6cEzX2QSFI4=";
+    hash = "sha256-kYznUgLe2hg8dOPJQVrl+zZQFAbiSkeHAgxiSiVsHoE=";
   };
 
-  cargoHash = "sha256-GPUOIDKlxk2P+cPmOPlpz/EM9TCXvHo41+1fQ0xAqto=";
+  cargoHash = "sha256-Knet/xIBZwbKWQHSVWCGxS+2W1qBRvQqEHhak6wWr94=";
 
   nativeBuildInputs = [
     pkg-config
