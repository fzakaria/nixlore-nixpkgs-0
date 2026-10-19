From: "Benedikt Ritter" <beneritter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 58/84] quark-goldleaf: update mvnHash after maven package update
Date: Mon, 19 Oct 2026 11:50:26 +0000
Message-ID: <575970.patch.c34b27ad4bb3@nixpkgs.nixlore.dev>
In-Reply-To: <575970@nixpkgs.nixlore.dev>
References: <575970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575970/commits/c34b27ad4bb3145e9a7931ca010fe3644481a366
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quark-goldleaf/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/qu/quark-goldleaf/package.nix b/pkgs/by-name/qu/quark-goldleaf/package.nix
index 84a0795f1a2c..84edbf39ebde 100644
--- a/pkgs/by-name/qu/quark-goldleaf/package.nix
+++ b/pkgs/by-name/qu/quark-goldleaf/package.nix
@@ -33,7 +33,7 @@ maven.buildMavenPackage rec {
   ];
 
   mvnJdk = jdk';
-  mvnHash = "sha256-gA3HsQZFa2POP9cyJLb1l8t3hrJYzDowhJU+5Xl79p4=";
+  mvnHash = "sha256-aozN9hAVBC805EIaU3IzNGJaR+oKkWshJdzutWODBT4=";
 
   # set fixed build timestamp for deterministic jar
   mvnParameters = "-Dproject.build.outputTimestamp=1980-01-01T00:00:02Z";
