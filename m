From: "Coca" <me@coca.codes>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] npins: add coca to maintainers
Date: Thu, 28 May 2026 11:23:49 +0000
Message-ID: <525181.patch.90eb6c55401a@nixpkgs.nixlore.dev>
In-Reply-To: <525181@nixpkgs.nixlore.dev>
References: <525181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525181/commits/90eb6c55401a85143f7499855fe0e6477ce36460
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 973497fcd1b7cdda4b144c0348bab29ea055dc38)
---
 pkgs/by-name/np/npins/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/np/npins/package.nix b/pkgs/by-name/np/npins/package.nix
index 1654acadff25..fde5c4268cb3 100644
--- a/pkgs/by-name/np/npins/package.nix
+++ b/pkgs/by-name/np/npins/package.nix
@@ -44,6 +44,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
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
