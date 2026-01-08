From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] karere: add aleksana to maintainers
Date: Thu, 08 Jan 2026 14:43:46 +0000
Message-ID: <478088.patch.81fe7cf7fa93@nixpkgs.nixlore.dev>
In-Reply-To: <478088@nixpkgs.nixlore.dev>
References: <478088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478088/commits/81fe7cf7fa93bb87500cc4a73c25c808ff7e3930
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/karere/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ka/karere/package.nix b/pkgs/by-name/ka/karere/package.nix
index 1461ec740954..2365d3b0fbc2 100644
--- a/pkgs/by-name/ka/karere/package.nix
+++ b/pkgs/by-name/ka/karere/package.nix
@@ -59,7 +59,10 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/tobagin/karere";
     changelog = "https://github.com/tobagin/karere/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ marcel ];
+    maintainers = with lib.maintainers; [
+      marcel
+      aleksana
+    ];
     mainProgram = "karere";
   };
 })
