From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/18] rpm: remove unused parameter darwinMinVersionHook
Date: Sat, 15 Nov 2025 19:34:34 +0000
Message-ID: <462019.patch.d8601ebfd374@nixpkgs.nixlore.dev>
In-Reply-To: <462019@nixpkgs.nixlore.dev>
References: <462019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462019/commits/d8601ebfd374fd54615190e729979ccca6a92628
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/rpm/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/package-management/rpm/default.nix b/pkgs/tools/package-management/rpm/default.nix
index 343004ddc324..756cf27da29d 100644
--- a/pkgs/tools/package-management/rpm/default.nix
+++ b/pkgs/tools/package-management/rpm/default.nix
@@ -19,7 +19,6 @@
   sqlite,
   zstd,
   libcap,
-  darwinMinVersionHook,
   openssl,
   #, libselinux
   rpm-sequoia,
