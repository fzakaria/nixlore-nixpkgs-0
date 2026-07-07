From: "Albert Chae" <albertchae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inngest: add albertchae to maintainers
Date: Tue, 07 Jul 2026 20:21:54 +0000
Message-ID: <539371.patch.9ceab8c31780@nixpkgs.nixlore.dev>
In-Reply-To: <539371@nixpkgs.nixlore.dev>
References: <539371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539371/commits/9ceab8c31780200bc278b175c0607eacfac914be
X-GitHub-Login: albertchae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/inngest/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/in/inngest/package.nix b/pkgs/by-name/in/inngest/package.nix
index 94fcf1527099..f71572ad50b6 100644
--- a/pkgs/by-name/in/inngest/package.nix
+++ b/pkgs/by-name/in/inngest/package.nix
@@ -99,7 +99,10 @@ buildGoModule (finalAttrs: {
     changelog = "https://github.com/inngest/inngest/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.sspl;
     sourceProvenance = with lib.sourceTypes; [ fromSource ];
-    maintainers = with lib.maintainers; [ kikos0 ];
+    maintainers = with lib.maintainers; [
+      albertchae
+      kikos0
+    ];
     mainProgram = "inngest";
     platforms = lib.lists.remove "x86_64-darwin" lib.platforms.all;
   };
