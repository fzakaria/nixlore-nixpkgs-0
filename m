From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] casadi: add changelog
Date: Tue, 30 Sep 2025 17:16:55 +0000
Message-ID: <447543.patch.78ea5008dcf4@nixpkgs.nixlore.dev>
In-Reply-To: <447543@nixpkgs.nixlore.dev>
References: <447543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447543/commits/78ea5008dcf419fe049ce00a10a673dc00c197c8
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/casadi/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ca/casadi/package.nix b/pkgs/by-name/ca/casadi/package.nix
index fbaf8cf27e3c..bd8e2ce0dea4 100644
--- a/pkgs/by-name/ca/casadi/package.nix
+++ b/pkgs/by-name/ca/casadi/package.nix
@@ -211,6 +211,7 @@ stdenv.mkDerivation (finalAttrs: {
       Python or Matlab/Octave
     '';
     homepage = "https://github.com/casadi/casadi";
+    changelog = "https://github.com/casadi/casadi/releases/tag/${finalAttrs.version}";
     license = lib.licenses.lgpl3Only;
     maintainers = with lib.maintainers; [ nim65s ];
     platforms = lib.platforms.all;
