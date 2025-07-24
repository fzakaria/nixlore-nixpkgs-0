From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] .git-blame-ignore-revs: add nixfmt 1.0.0 commits
Date: Thu, 24 Jul 2025 17:36:55 +0000
Message-ID: <428114.patch.969b20034661@nixpkgs.nixlore.dev>
In-Reply-To: <428114@nixpkgs.nixlore.dev>
References: <428114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428114/commits/969b2003466122d52d5c9b608ad89bbb0865584b
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .git-blame-ignore-revs | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/.git-blame-ignore-revs b/.git-blame-ignore-revs
index bf70344d74f1..d7c6649e1125 100644
--- a/.git-blame-ignore-revs
+++ b/.git-blame-ignore-revs
@@ -281,3 +281,7 @@ b4532efe93882ae2e3fc579929a42a5a56544146
 
 # emacs: keep elpa/nongnu/melpa package overrides sorted
 9f2faf683ed48704aa17f693208a13aa64e22181
+
+# nixfmt 1.0.0
+62fe01651911043bd3db0add920af3d2935d9869 # !autorebase nix-shell --run treefmt
+5a0711127cd8b916c3d3128f473388c8c79df0da # !autorebase nix-shell --run treefmt
