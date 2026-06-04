From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.apcaccess: add meta.changelog
Date: Thu, 04 Jun 2026 12:32:06 +0000
Message-ID: <527957.patch.61006c1b34f7@nixpkgs.nixlore.dev>
In-Reply-To: <527957@nixpkgs.nixlore.dev>
References: <527957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527957/commits/61006c1b34f70d670b9de64bca0e8ec501326345
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/apcaccess/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/apcaccess/default.nix b/pkgs/development/python-modules/apcaccess/default.nix
index 7b38dca90067..2e14b11b614d 100644
--- a/pkgs/development/python-modules/apcaccess/default.nix
+++ b/pkgs/development/python-modules/apcaccess/default.nix
@@ -33,6 +33,7 @@ buildPythonPackage (finalAttrs: {
     description = "Library offers programmatic access to the status information provided by apcupsd over its Network Information Server";
     mainProgram = "apcaccess";
     homepage = "https://github.com/flyte/apcaccess";
+    changelog = "https://github.com/flyte/apcaccess/releases/tag/${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ uvnikita ];
   };
