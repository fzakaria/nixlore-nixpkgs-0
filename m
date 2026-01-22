From: =?utf-8?q?Dyego_Aur=C3=A9lio?= <dyegoaurelio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] .git-blame-ignore-revs: add nixfmt 1.2.0 commit
Date: Thu, 22 Jan 2026 22:47:57 +0000
Message-ID: <482830.patch.cc2cee1c3e05@nixpkgs.nixlore.dev>
In-Reply-To: <482830@nixpkgs.nixlore.dev>
References: <482830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482830/commits/cc2cee1c3e059e533e9470d0f93ce0e2966b3ac5
X-GitHub-Login: dyegoaurelio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .git-blame-ignore-revs | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/.git-blame-ignore-revs b/.git-blame-ignore-revs
index 84c1ef159bab..a9b173e556e9 100644
--- a/.git-blame-ignore-revs
+++ b/.git-blame-ignore-revs
@@ -310,3 +310,6 @@ c283f32d296564fd649ef3ed268c1f1f7b199c49 # !autorebase nix-shell --run treefmt
 
 # treewide: clean up 'meta = with' pattern
 cca3b04b44a5c57502fe2440cc3d2114779cc40c
+
+# nixfmt 1.2.0
+2066ff656fe3e7ab0f3102877bfe3e60509996ee # !autorebase nix-shell --run treefmt
