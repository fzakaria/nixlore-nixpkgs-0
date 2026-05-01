From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] litecli: add iamanaws as maintainer
Date: Fri, 01 May 2026 00:56:34 +0000
Message-ID: <515251.patch.a77979b0ee48@nixpkgs.nixlore.dev>
In-Reply-To: <515251@nixpkgs.nixlore.dev>
References: <515251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515251/commits/a77979b0ee4836795a455ef3eacba2db29ad9d18
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/litecli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/litecli/package.nix b/pkgs/by-name/li/litecli/package.nix
index f865ba5927ee..c860b6bf5f6f 100644
--- a/pkgs/by-name/li/litecli/package.nix
+++ b/pkgs/by-name/li/litecli/package.nix
@@ -54,6 +54,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     homepage = "https://litecli.com";
     changelog = "https://github.com/dbcli/litecli/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.bsd3;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ iamanaws ];
   };
 })
