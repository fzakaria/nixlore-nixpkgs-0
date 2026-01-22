From: =?utf-8?q?Dyego_Aur=C3=A9lio?= <dyegoaurelio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] .git-blame-ignore-revs: add nixfmt 1.2.0 commit
Date: Thu, 22 Jan 2026 22:50:46 +0000
Message-ID: <482833.patch.ba5683395e33@nixpkgs.nixlore.dev>
In-Reply-To: <482833@nixpkgs.nixlore.dev>
References: <482833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482833/commits/ba5683395e33783b649f0cfebbf4695bbf34861b
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d99177a3afe613af8a6796ab6eea9e746555ebb5)
---
 .git-blame-ignore-revs | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/.git-blame-ignore-revs b/.git-blame-ignore-revs
index 84c1ef159bab..1809aecdb2bb 100644
--- a/.git-blame-ignore-revs
+++ b/.git-blame-ignore-revs
@@ -310,3 +310,6 @@ c283f32d296564fd649ef3ed268c1f1f7b199c49 # !autorebase nix-shell --run treefmt
 
 # treewide: clean up 'meta = with' pattern
 cca3b04b44a5c57502fe2440cc3d2114779cc40c
+
+# nixfmt 1.2.0
+d8233b866ba074173b4ccc2182ae1508b8363c2d # !autorebase nix-shell --run treefmt
