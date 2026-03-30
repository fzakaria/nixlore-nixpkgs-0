From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] x2t: add mainProgram
Date: Mon, 30 Mar 2026 09:04:38 +0000
Message-ID: <504934.patch.17e29f2eecf6@nixpkgs.nixlore.dev>
In-Reply-To: <504934@nixpkgs.nixlore.dev>
References: <504934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504934/commits/17e29f2eecf68d87611ca25c97969e1f09d6f25c
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/onlyoffice-documentserver/x2t.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/on/onlyoffice-documentserver/x2t.nix b/pkgs/by-name/on/onlyoffice-documentserver/x2t.nix
index 52f753a3566b..e9b8f726926b 100644
--- a/pkgs/by-name/on/onlyoffice-documentserver/x2t.nix
+++ b/pkgs/by-name/on/onlyoffice-documentserver/x2t.nix
@@ -1070,5 +1070,6 @@ buildCoreComponent "X2tConverter/build/Qt" {
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [ raboof ];
     platforms = lib.platforms.linux;
+    mainProgram = "x2t";
   };
 }
