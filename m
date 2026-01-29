From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyroscope: 1.18.0 -> pyroscope-1.18.1
Date: Thu, 29 Jan 2026 23:54:04 +0000
Message-ID: <485176.patch.b8ab5a00e356@nixpkgs.nixlore.dev>
In-Reply-To: <485176@nixpkgs.nixlore.dev>
References: <485176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485176/commits/b8ab5a00e3569b6030c13bbdb597d5a1b1359572
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pyroscope/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/py/pyroscope/package.nix b/pkgs/by-name/py/pyroscope/package.nix
index 4e99c54b8bb5..181ff06ec0b9 100644
--- a/pkgs/by-name/py/pyroscope/package.nix
+++ b/pkgs/by-name/py/pyroscope/package.nix
@@ -10,7 +10,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "pyroscope";
-  version = "1.18.0";
+  version = "pyroscope-1.18.1";
 
   src = fetchFromGitHub {
     owner = "grafana";
