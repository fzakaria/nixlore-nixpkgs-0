From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] redumper: add `keenanweaver` to maintainers
Date: Sun, 11 Oct 2026 12:15:24 +0000
Message-ID: <572787.patch.6376bb802640@nixpkgs.nixlore.dev>
In-Reply-To: <572787@nixpkgs.nixlore.dev>
References: <572787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572787/commits/6376bb802640b72f12f13b74e178366d503a8822
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/redumper/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/redumper/package.nix b/pkgs/by-name/re/redumper/package.nix
index 5ab59d5c83d9..56f80ca49182 100644
--- a/pkgs/by-name/re/redumper/package.nix
+++ b/pkgs/by-name/re/redumper/package.nix
@@ -60,7 +60,10 @@ llvmPackages.libcxxStdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/superg/redumper";
     changelog = "https://github.com/superg/redumper/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ hughobrien ];
+    maintainers = with lib.maintainers; [
+      hughobrien
+      keenanweaver
+    ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
     mainProgram = "redumper";
   };
