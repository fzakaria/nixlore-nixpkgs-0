From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] chroma: add miniharinn as a maintainer
Date: Sun, 05 Apr 2026 17:14:18 +0000
Message-ID: <507001.patch.806f1018e257@nixpkgs.nixlore.dev>
In-Reply-To: <507001@nixpkgs.nixlore.dev>
References: <507001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507001/commits/806f1018e257fd02b55d70b5b798387015058480
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chroma/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ch/chroma/package.nix b/pkgs/by-name/ch/chroma/package.nix
index bf53e418ff5b..1d0f269ac805 100644
--- a/pkgs/by-name/ch/chroma/package.nix
+++ b/pkgs/by-name/ch/chroma/package.nix
@@ -30,7 +30,10 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/alecthomas/chroma";
     description = "General purpose syntax highlighter in pure Go";
     license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.sternenseemann ];
+    maintainers = with lib.maintainers; [
+      sternenseemann
+      miniharinn
+    ];
     mainProgram = "chroma";
   };
 })
