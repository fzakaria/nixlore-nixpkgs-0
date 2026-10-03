From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] evil-winrm: add myself as a maintainer
Date: Sat, 03 Oct 2026 18:30:57 +0000
Message-ID: <569920.patch.5685226d4e2f@nixpkgs.nixlore.dev>
In-Reply-To: <569920@nixpkgs.nixlore.dev>
References: <569920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569920/commits/5685226d4e2fd40070f751de978f684b9b9820c0
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ev/evil-winrm/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ev/evil-winrm/package.nix b/pkgs/by-name/ev/evil-winrm/package.nix
index 4aa8b7b892ab..7ecd6a767623 100644
--- a/pkgs/by-name/ev/evil-winrm/package.nix
+++ b/pkgs/by-name/ev/evil-winrm/package.nix
@@ -74,6 +74,7 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "evil-winrm";
     homepage = "https://github.com/Hackplayers/evil-winrm";
     changelog = "https://github.com/Hackplayers/evil-winrm/blob/v${finalAttrs.version}/CHANGELOG.md";
+    maintainers = with lib.maintainers; [ letgamer ];
     license = lib.licenses.lgpl3Plus;
   };
 })
