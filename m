From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] streamrip: adopt
Date: Sun, 27 Sep 2026 16:45:25 +0000
Message-ID: <567557.patch.571dbb723775@nixpkgs.nixlore.dev>
In-Reply-To: <567557@nixpkgs.nixlore.dev>
References: <567557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567557/commits/571dbb72377593b6f88799d6177c7b73b0edb397
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/streamrip/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/st/streamrip/package.nix b/pkgs/by-name/st/streamrip/package.nix
index a976ba74b0f1..8c67fcc18d0c 100644
--- a/pkgs/by-name/st/streamrip/package.nix
+++ b/pkgs/by-name/st/streamrip/package.nix
@@ -71,7 +71,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     description = "Scriptable music downloader for Qobuz, Tidal, SoundCloud, and Deezer";
     homepage = "https://github.com/nathom/streamrip";
     license = lib.licenses.gpl3Only;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.quantenzitrone ];
     mainProgram = "rip";
   };
 })
