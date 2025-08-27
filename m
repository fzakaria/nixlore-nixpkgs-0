From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers/README: improve suggestion to check githubId
Date: Wed, 27 Aug 2025 10:42:04 +0000
Message-ID: <437469.patch.7ae40d63c33d@nixpkgs.nixlore.dev>
In-Reply-To: <437469@nixpkgs.nixlore.dev>
References: <437469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437469/commits/7ae40d63c33d9f640d55f63fe266c163333812bc
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's actually easier to request the user by ID and check the name
matches, because the name is going to differ more significantly on a
typo than the ID.
---
 maintainers/README.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/maintainers/README.md b/maintainers/README.md
index 83e9e50a23f6..a8700337e2dc 100644
--- a/maintainers/README.md
+++ b/maintainers/README.md
@@ -139,7 +139,7 @@ When adding users to [`maintainer-list.nix`](./maintainer-list.nix), the followi
 
   First, make sure that the listed GitHub handle matches the author of the commit.
 
-  Then, visit the URL `https://api.github.com/users/ghost` and validate that the `id` field matches the provided `githubId`.
+  Then, visit the URL `https://api.github.com/user/10137` and validate that the `login` field matches the provided `github` handle.
 
 ### Maintainer teams
 
