From: "Kajus Naujokaitis" <kajusn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fingwit: add kajusnau to maintainers
Date: Mon, 08 Jun 2026 14:12:16 +0000
Message-ID: <529539.patch.0a61d0d53a60@nixpkgs.nixlore.dev>
In-Reply-To: <529539@nixpkgs.nixlore.dev>
References: <529539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529539/commits/0a61d0d53a6024992c94c911b6141e55b091b334
X-GitHub-Login: kajusnau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Kajus Naujokaitis <kajusn@gmail.com>
---
 pkgs/by-name/fi/fingwit/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/fi/fingwit/package.nix b/pkgs/by-name/fi/fingwit/package.nix
index b400752708f6..690f94a1641a 100644
--- a/pkgs/by-name/fi/fingwit/package.nix
+++ b/pkgs/by-name/fi/fingwit/package.nix
@@ -82,5 +82,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
     license = lib.licenses.gpl3;
     platforms = lib.platforms.linux;
     mainProgram = "fingwit";
+    maintainers = with lib.maintainers; [
+      kajusnau
+    ];
   };
 })
