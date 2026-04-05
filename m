From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] chroma: remove sternenseemann from maintainers
Date: Sun, 05 Apr 2026 17:14:19 +0000
Message-ID: <507001.patch.5742d83342ae@nixpkgs.nixlore.dev>
In-Reply-To: <507001@nixpkgs.nixlore.dev>
References: <507001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507001/commits/5742d83342aecffb70b65a9a949e5a5c476e6316
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As requested in #507001
---
 pkgs/by-name/ch/chroma/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/ch/chroma/package.nix b/pkgs/by-name/ch/chroma/package.nix
index 1d0f269ac805..04b828b673ef 100644
--- a/pkgs/by-name/ch/chroma/package.nix
+++ b/pkgs/by-name/ch/chroma/package.nix
@@ -30,10 +30,7 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/alecthomas/chroma";
     description = "General purpose syntax highlighter in pure Go";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      sternenseemann
-      miniharinn
-    ];
+    maintainers = with lib.maintainers; [ miniharinn ];
     mainProgram = "chroma";
   };
 })
