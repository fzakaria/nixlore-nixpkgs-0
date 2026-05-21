From: "Coca" <me@coca.codes>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] npins: add coca to maintainers
Date: Thu, 21 May 2026 12:49:32 +0000
Message-ID: <522644.patch.973497fcd1b7@nixpkgs.nixlore.dev>
In-Reply-To: <522644@nixpkgs.nixlore.dev>
References: <522644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522644/commits/973497fcd1b7cdda4b144c0348bab29ea055dc38
X-GitHub-Login: Coca162
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/np/npins/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/np/npins/package.nix b/pkgs/by-name/np/npins/package.nix
index 50fa556c5f96..5ada2c733909 100644
--- a/pkgs/by-name/np/npins/package.nix
+++ b/pkgs/by-name/np/npins/package.nix
@@ -42,6 +42,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "npins";
     homepage = "https://github.com/andir/npins";
     license = lib.licenses.eupl12;
-    maintainers = with lib.maintainers; [ piegames ];
+    maintainers = with lib.maintainers; [
+      piegames
+      coca
+    ];
   };
 })
