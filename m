From: "EnovaMaker" <enovamaker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mscp: add enovamaker to maintainers
Date: Mon, 05 Oct 2026 11:36:43 +0000
Message-ID: <570478.patch.52a639f39961@nixpkgs.nixlore.dev>
In-Reply-To: <570478@nixpkgs.nixlore.dev>
References: <570478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570478/commits/52a639f39961bd8f6ae0b153165dc752a8d1ea05
X-GitHub-Login: EnovaMaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ms/mscp/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ms/mscp/package.nix b/pkgs/by-name/ms/mscp/package.nix
index 3dc6cfe43eff..49eb899e9625 100644
--- a/pkgs/by-name/ms/mscp/package.nix
+++ b/pkgs/by-name/ms/mscp/package.nix
@@ -40,5 +40,6 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "mscp";
     license = lib.licenses.gpl3Only;
     platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ enovamaker ];
   };
 })
