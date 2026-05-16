From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] git-hound: modernize
Date: Sat, 16 May 2026 19:12:12 +0000
Message-ID: <521060.patch.26918a781244@nixpkgs.nixlore.dev>
In-Reply-To: <521060@nixpkgs.nixlore.dev>
References: <521060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521060/commits/26918a78124498ecbc93fa774c161e17d605d597
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-hound/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/git-hound/package.nix b/pkgs/by-name/gi/git-hound/package.nix
index acb9fbda42ae..d71b4c94dc8a 100644
--- a/pkgs/by-name/gi/git-hound/package.nix
+++ b/pkgs/by-name/gi/git-hound/package.nix
@@ -29,8 +29,8 @@ buildGoModule (finalAttrs: {
       and a unique result scoring system.
     '';
     homepage = "https://github.com/tillson/git-hound";
-    changelog = "https://github.com/tillson/git-hound/releases/tag/v${finalAttrs.version}";
-    license = with lib.licenses; [ mit ];
+    changelog = "https://github.com/tillson/git-hound/releases/tag/v${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "git-hound";
   };
