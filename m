From: "zinzilulo" <214774502+zinzilulo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] eepers: add zinzilulo to maintainers
Date: Thu, 30 Jul 2026 12:51:06 +0000
Message-ID: <547393.patch.3c097f927691@nixpkgs.nixlore.dev>
In-Reply-To: <547393@nixpkgs.nixlore.dev>
References: <547393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547393/commits/3c097f927691e1ad905b30906c69f8a7b95503c7
X-GitHub-Login: zinzilulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ee/eepers/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ee/eepers/package.nix b/pkgs/by-name/ee/eepers/package.nix
index 8cd76c1f7bfc..eed8e26e1191 100644
--- a/pkgs/by-name/ee/eepers/package.nix
+++ b/pkgs/by-name/ee/eepers/package.nix
@@ -74,7 +74,10 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/tsoding/eepers";
     changelog = "https://github.com/tsoding/eepers/blob/${finalAttrs.src.rev}/CHANGELOG.txt";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ GaetanLepage ];
+    maintainers = with lib.maintainers; [
+      GaetanLepage
+      zinzilulo
+    ];
     mainProgram = "eepers";
     platforms = lib.platforms.all;
   };
