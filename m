From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] graphest: 1.8.2-unstable-2026-01-21 -> 1.9.1
Date: Tue, 20 Oct 2026 02:41:07 +0000
Message-ID: <576205.patch.08f3fdf5edc7@nixpkgs.nixlore.dev>
In-Reply-To: <576205@nixpkgs.nixlore.dev>
References: <576205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576205/commits/08f3fdf5edc7185476b12a1def763576eb4ccf10
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/graphest/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gr/graphest/package.nix b/pkgs/by-name/gr/graphest/package.nix
index 4f659f844e03..7f9ec7de56d3 100644
--- a/pkgs/by-name/gr/graphest/package.nix
+++ b/pkgs/by-name/gr/graphest/package.nix
@@ -24,7 +24,7 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "graphest";
   # 1.8.2 cannot build due to https://github.com/NixOS/nixpkgs/issues/483500
-  version = "1.8.2-unstable-2026-01-21";
+  version = "1.9.1";
 
   src = fetchFromGitHub {
     owner = "unageek";
