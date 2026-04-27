From: "Sergei Volkov" <taranarmo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.greenback: fix changelog link
Date: Mon, 27 Apr 2026 20:18:30 +0000
Message-ID: <514176.patch.62138a501f12@nixpkgs.nixlore.dev>
In-Reply-To: <514176@nixpkgs.nixlore.dev>
References: <514176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514176/commits/62138a501f129caae6e05c7bb22fe9d53c089acc
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/greenback/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/greenback/default.nix b/pkgs/development/python-modules/greenback/default.nix
index 3cbf47a7a5a1..b287188af03f 100644
--- a/pkgs/development/python-modules/greenback/default.nix
+++ b/pkgs/development/python-modules/greenback/default.nix
@@ -40,7 +40,7 @@ buildPythonPackage rec {
   meta = {
     description = "Use anyio and asyncio from synchronous code";
     homepage = "https://github.com/oremanj/greenback";
-    changelog = "https://github.com/oremanj/greenback/blob/${src.rev}/CHANGES.rst";
+    changelog = "https://github.com/oremanj/greenback/blob/${src.tag}/docs/source/history.rst";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ taranarmo ];
   };
