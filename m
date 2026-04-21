From: "Jo" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] humblebundle-downloader: simplify license
Date: Tue, 21 Apr 2026 11:02:56 +0000
Message-ID: <512053.patch.4adea636ddf4@nixpkgs.nixlore.dev>
In-Reply-To: <512053@nixpkgs.nixlore.dev>
References: <512053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512053/commits/4adea636ddf412f939236f72f88e578eb1d0f1c5
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No need to use a list for a singular license.
---
 pkgs/by-name/hu/humblebundle-downloader/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/hu/humblebundle-downloader/package.nix b/pkgs/by-name/hu/humblebundle-downloader/package.nix
index 4cc84a78f0af..7be31c6e5151 100644
--- a/pkgs/by-name/hu/humblebundle-downloader/package.nix
+++ b/pkgs/by-name/hu/humblebundle-downloader/package.nix
@@ -30,7 +30,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     mainProgram = "hbd";
     homepage = "https://github.com/xtream1101/humblebundle-downloader";
     changelog = "https://github.com/xtream1101/humblebundle-downloader/blob/${finalAttrs.src.tag}/CHANGELOG.md";
-    license = with lib.licenses; [ mit ];
+    license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ jopejoe1 ];
   };
 })
