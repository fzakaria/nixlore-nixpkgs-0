From: "Nikolaus Thiel" <klt@fsfe.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add kaelte
Date: Tue, 10 Nov 2026 12:29:35 +0000
Message-ID: <586069.patch.7b771f8bd717@nixpkgs.nixlore.dev>
In-Reply-To: <586069@nixpkgs.nixlore.dev>
References: <586069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586069/commits/7b771f8bd7175f8044d7f7cc0e8a63efe2a4d84d
X-GitHub-Login: kaelte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add Nikolaus Thiel as maintainer, with GitHub, email, Matrix and
the GPG key used to sign commits.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 maintainers/maintainer-list.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 4bf41c694010..4d773c711927 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -14866,6 +14866,14 @@
     github = "kaeeraa";
     githubId = 99148867;
   };
+  kaelte = {
+    email = "klt@fsfe.org";
+    github = "kaelte";
+    githubId = 10630145;
+    keys = [ { fingerprint = "CB01 1CF2 3C98 7401 7A87  3F03 D9C3 7709 CB60 C7F9"; } ];
+    matrix = "@klt:fsfe.org";
+    name = "Nikolaus Thiel";
+  };
   kagehisa = {
     name = "Sven Woelfel";
     email = "woelfel.pub@gmail.com";
