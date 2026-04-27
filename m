From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] etebase-server: fix changelog URL
Date: Mon, 27 Apr 2026 19:25:57 +0000
Message-ID: <514154.patch.cf7ebe7bef57@nixpkgs.nixlore.dev>
In-Reply-To: <514154@nixpkgs.nixlore.dev>
References: <514154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514154/commits/cf7ebe7bef5754544cddcdb49fd52d8ad30c92fe
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/et/etebase-server/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/et/etebase-server/package.nix b/pkgs/by-name/et/etebase-server/package.nix
index 5c9a24226784..1308919281c0 100644
--- a/pkgs/by-name/et/etebase-server/package.nix
+++ b/pkgs/by-name/et/etebase-server/package.nix
@@ -64,7 +64,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     homepage = "https://github.com/etesync/server";
     description = "Etebase (EteSync 2.0) server so you can run your own";
     mainProgram = "etebase-server";
-    changelog = "https://github.com/etesync/server/blob/${finalAttrs.version}/ChangeLog.md";
+    changelog = "https://github.com/etesync/server/blob/v${finalAttrs.version}/ChangeLog.md";
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [
       felschr
