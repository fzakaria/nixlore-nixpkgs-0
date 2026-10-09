From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] smenu: fix license
Date: Fri, 09 Oct 2026 17:06:33 +0000
Message-ID: <572187.patch.503495e4733f@nixpkgs.nixlore.dev>
In-Reply-To: <572187@nixpkgs.nixlore.dev>
References: <572187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572187/commits/503495e4733ffcbb33b00b054a8cddfd2385a186
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/by-name/sm/smenu/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sm/smenu/package.nix b/pkgs/by-name/sm/smenu/package.nix
index 22b9a0c8c133..733e26f90606 100644
--- a/pkgs/by-name/sm/smenu/package.nix
+++ b/pkgs/by-name/sm/smenu/package.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
       input to create a nice selection window just below the cursor. Once done,
       your selection will be sent to standard output.
     '';
-    license = lib.licenses.gpl2Only;
+    license = lib.licenses.mpl20;
     maintainers = with lib.maintainers; [ matthiasbeyer ];
     platforms = lib.platforms.unix;
     mainProgram = "smenu";
