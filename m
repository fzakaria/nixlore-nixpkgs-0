From: "DSeeLP" <46624152+DSeeLP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dart.flutter_discord_rpc: add 1.1.0
Date: Tue, 21 Oct 2025 18:46:12 +0000
Message-ID: <454294.patch.7aea7e1aa972@nixpkgs.nixlore.dev>
In-Reply-To: <454294@nixpkgs.nixlore.dev>
References: <454294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454294/commits/7aea7e1aa97286f674c13cd98a1c1ee046da376e
X-GitHub-Login: DSeeLP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dart/package-source-builders/flutter_discord_rpc/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/dart/package-source-builders/flutter_discord_rpc/default.nix b/pkgs/development/compilers/dart/package-source-builders/flutter_discord_rpc/default.nix
index b4aec34f897c..513c0a44cbdf 100644
--- a/pkgs/development/compilers/dart/package-source-builders/flutter_discord_rpc/default.nix
+++ b/pkgs/development/compilers/dart/package-source-builders/flutter_discord_rpc/default.nix
@@ -17,6 +17,7 @@ let
     cargoHash =
       {
         _1_0_0 = "sha256-C9WDE9+6V59yNCNVeMUY5lRpMJ+8XWpHpxzdTmz+/Yw=";
+        _1_1_0 = "sha256-Kztnt30EcqjXUNEAJW65P6yLjdnyW4Q+lHe6qlCe3xM=";
       }
       .${"_" + (lib.replaceStrings [ "." ] [ "_" ] version)} or (throw ''
         Unsupported version of pub 'flutter_discord_rpc': '${version}'
