From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] dwl: add ar4m1s to maintainers
Date: Sun, 06 Sep 2026 05:27:36 +0000
Message-ID: <560426.patch.75dcf96fe958@nixpkgs.nixlore.dev>
In-Reply-To: <560426@nixpkgs.nixlore.dev>
References: <560426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560426/commits/75dcf96fe95862c7b4bacc775a69aebd505e09e1
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dw/dwl/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/dw/dwl/package.nix b/pkgs/by-name/dw/dwl/package.nix
index f3e5ac5a07f3..eb5a5256614b 100644
--- a/pkgs/by-name/dw/dwl/package.nix
+++ b/pkgs/by-name/dw/dwl/package.nix
@@ -119,6 +119,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       evanwporter
       miniharinn
+      ar4m1s
     ];
     inherit (wayland.meta) platforms;
     mainProgram = "dwl";
