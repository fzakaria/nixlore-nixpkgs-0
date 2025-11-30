From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] uwhoisd: update changelog entry
Date: Sun, 30 Nov 2025 14:32:50 +0000
Message-ID: <466579.patch.b3bfee3c7171@nixpkgs.nixlore.dev>
In-Reply-To: <466579@nixpkgs.nixlore.dev>
References: <466579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466579/commits/b3bfee3c7171d1c65f83c4648e9f64d074224cbc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uw/uwhoisd/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/uw/uwhoisd/package.nix b/pkgs/by-name/uw/uwhoisd/package.nix
index ddf1f39485d8..1ecee5d54a3c 100644
--- a/pkgs/by-name/uw/uwhoisd/package.nix
+++ b/pkgs/by-name/uw/uwhoisd/package.nix
@@ -32,7 +32,7 @@ python3.pkgs.buildPythonApplication rec {
   meta = {
     description = "Universal WHOIS proxy server";
     homepage = "https://github.com/kgaughan/uwhoisd";
-    changelog = "https://github.com/kgaughan/uwhoisd/blob/${src.tag}/ChangeLog";
+    changelog = "https://github.com/kgaughan/uwhoisd/releases/tag/${src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
