From: "Rhys Davies" <rhys@memes.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deterministic-zip: Licence changed to gpl3Only
Date: Sun, 22 Mar 2026 08:23:12 +0000
Message-ID: <502140.patch.28285f57492b@nixpkgs.nixlore.dev>
In-Reply-To: <502140@nixpkgs.nixlore.dev>
References: <502140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502140/commits/28285f57492bcc58fa10520dd96d76792d19b71e
X-GitHub-Login: rhysmdnz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deterministic-zip/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/de/deterministic-zip/package.nix b/pkgs/by-name/de/deterministic-zip/package.nix
index d8e8f5d43054..b529cc49014a 100644
--- a/pkgs/by-name/de/deterministic-zip/package.nix
+++ b/pkgs/by-name/de/deterministic-zip/package.nix
@@ -30,7 +30,7 @@ buildGoModule (finalAttrs: {
     description = "Simple (almost drop-in) replacement for zip that produces deterministic files";
     mainProgram = "deterministic-zip";
     homepage = "https://github.com/timo-reymann/deterministic-zip";
-    license = lib.licenses.unfreeRedistributable;
+    license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ rhysmdnz ];
   };
 })
