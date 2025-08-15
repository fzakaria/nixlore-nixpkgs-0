From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] comet-gog: add aidalgol to maintainers
Date: Fri, 15 Aug 2025 19:56:01 +0000
Message-ID: <434055.patch.43c0539ade83@nixpkgs.nixlore.dev>
In-Reply-To: <434055@nixpkgs.nixlore.dev>
References: <434055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434055/commits/43c0539ade832a62a6978545cfebc2f675825c55
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/comet-gog/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/comet-gog/package.nix b/pkgs/by-name/co/comet-gog/package.nix
index c0d17cf6e886..171026bbb31e 100644
--- a/pkgs/by-name/co/comet-gog/package.nix
+++ b/pkgs/by-name/co/comet-gog/package.nix
@@ -78,6 +78,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/imLinguin/comet";
     license = lib.licenses.gpl3Plus;
     mainProgram = "comet";
-    maintainers = with lib.maintainers; [ tomasajt ];
+    maintainers = with lib.maintainers; [
+      tomasajt
+      aidalgol
+    ];
   };
 })
