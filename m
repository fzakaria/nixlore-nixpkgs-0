From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] unifi-protect-backup: unpin apprise
Date: Thu, 20 Aug 2026 19:09:47 +0000
Message-ID: <554791.patch.1236dced86df@nixpkgs.nixlore.dev>
In-Reply-To: <554791@nixpkgs.nixlore.dev>
References: <554791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554791/commits/1236dced86dff468e62e55e20d46788ec7c382d2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unifi-protect-backup/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/un/unifi-protect-backup/package.nix b/pkgs/by-name/un/unifi-protect-backup/package.nix
index fe92711bd6d4..1fe588b196a5 100644
--- a/pkgs/by-name/un/unifi-protect-backup/package.nix
+++ b/pkgs/by-name/un/unifi-protect-backup/package.nix
@@ -29,6 +29,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   pythonRelaxDeps = [
     "aiorun"
     "aiosqlite"
+    "apprise"
     "click"
     "uiprotect"
   ];
