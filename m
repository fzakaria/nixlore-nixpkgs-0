From: "PerchunPak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ci/treefmt: enable ruff-format
Date: Mon, 15 Dec 2025 14:53:22 +0000
Message-ID: <471048.patch.fb363e43aad2@nixpkgs.nixlore.dev>
In-Reply-To: <471048@nixpkgs.nixlore.dev>
References: <471048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471048/commits/fb363e43aad2bd8936a856b4ede2fedea96a7cc0
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/ci/default.nix b/ci/default.nix
index 73c05a3529f5..01fdb2cf00d0 100644
--- a/ci/default.nix
+++ b/ci/default.nix
@@ -143,6 +143,8 @@ let
         };
 
         programs.zizmor.enable = true;
+
+        programs.ruff-format.enable = true;
       };
       fs = pkgs.lib.fileset;
       nixFilesSrc = fs.toSource {
