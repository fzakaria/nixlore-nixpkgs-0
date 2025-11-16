From: "c3n21" <nonno.felice69uwu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix(sonarlint-ls): update mvnHash
Date: Sun, 16 Nov 2025 15:30:34 +0000
Message-ID: <462269.patch.e00312cfbb8c@nixpkgs.nixlore.dev>
In-Reply-To: <462269@nixpkgs.nixlore.dev>
References: <462269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462269/commits/e00312cfbb8c151e98a6c74033d1408a87de0452
X-GitHub-Login: c3n21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sonarlint-ls/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/so/sonarlint-ls/package.nix b/pkgs/by-name/so/sonarlint-ls/package.nix
index 5e4641635503..41cc673a7787 100644
--- a/pkgs/by-name/so/sonarlint-ls/package.nix
+++ b/pkgs/by-name/so/sonarlint-ls/package.nix
@@ -26,7 +26,7 @@ maven.buildMavenPackage rec {
   };
 
   mvnJdk = jdk17;
-  mvnHash = "sha256-cRDrd2QysN3KCndfdnTn8/hXuJ1xd28GcE8vrd6ILuM=";
+  mvnHash = "sha256-Fk6JPMmzz7YnPWOdWKOXQ8z6bdYuXSgQdWBOaIlpd4A=";
 
   # Disables failing tests which either need network access or are flaky.
   mvnParameters = lib.escapeShellArgs [
