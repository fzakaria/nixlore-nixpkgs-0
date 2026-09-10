From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-test-driver: add license
Date: Thu, 10 Sep 2026 23:06:56 +0000
Message-ID: <562021.patch.b353992c8533@nixpkgs.nixlore.dev>
In-Reply-To: <562021@nixpkgs.nixlore.dev>
References: <562021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562021/commits/b353992c8533f10eb848dc98e811ca83fc68313d
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/test-driver/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/lib/test-driver/default.nix b/nixos/lib/test-driver/default.nix
index b2221e06629c..a18aebc44e5a 100644
--- a/nixos/lib/test-driver/default.nix
+++ b/nixos/lib/test-driver/default.nix
@@ -89,4 +89,6 @@ buildPythonApplication {
     echo -e "\x1b[32m## run ruff format\x1b[0m"
     ruff format --check --diff .
   '';
+
+  meta.license = lib.licenses.mit;
 }
