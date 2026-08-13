From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages: don't put R deps into nativeBuildInputs
Date: Thu, 13 Aug 2026 19:55:14 +0000
Message-ID: <552398.patch.3ecb4f82d3bd@nixpkgs.nixlore.dev>
In-Reply-To: <552398@nixpkgs.nixlore.dev>
References: <552398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552398/commits/3ecb4f82d3bdd4bbb8e616412964105bc1d3eaa4
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 2f079bbfeba5..9f8650186008 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -64,7 +64,6 @@ let
         };
         inherit doCheck requireX;
         propagatedBuildInputs = depends;
-        nativeBuildInputs = depends;
         meta.homepage = mkHomepage (args // { inherit name; });
         meta.platforms = platforms;
         meta.hydraPlatforms = hydraPlatforms;
