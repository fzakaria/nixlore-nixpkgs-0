From: "Darwin D Wu" <darwin67@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] add darwin to maintainers list
Date: Tue, 21 Apr 2026 07:08:41 +0000
Message-ID: <512002.patch.735853a6e244@nixpkgs.nixlore.dev>
In-Reply-To: <512002@nixpkgs.nixlore.dev>
References: <512002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512002/commits/735853a6e244c294a6c9508e909c250467c1c67e
X-GitHub-Login: darwin67
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix     | 5 +++++
 pkgs/by-name/in/inngest/package.nix | 2 +-
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 787280f1b699..4509f9358a11 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -6070,6 +6070,11 @@
     github = "darkyzhou";
     githubId = 7220778;
   };
+  darwin67 = {
+    name = "Darwin D Wu";
+    github = "darwin67";
+    githubId = 5746693;
+  };
   daru-san = {
     name = "Daru";
     email = "zadarumaka@proton.me";
diff --git a/pkgs/by-name/in/inngest/package.nix b/pkgs/by-name/in/inngest/package.nix
index a772036c043a..5965e5fc0894 100644
--- a/pkgs/by-name/in/inngest/package.nix
+++ b/pkgs/by-name/in/inngest/package.nix
@@ -69,6 +69,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     mainProgram = "inngest";
     platforms = lib.attrNames sources;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ darwin67 ];
   };
 })
