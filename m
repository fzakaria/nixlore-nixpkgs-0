From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] llvm: fix typo in readme
Date: Mon, 01 Sep 2025 19:44:26 +0000
Message-ID: <439306.patch.bc28bc583a76@nixpkgs.nixlore.dev>
In-Reply-To: <439306@nixpkgs.nixlore.dev>
References: <439306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439306/commits/bc28bc583a76c66c68798f8b915aa97549b2b5fc
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/README.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/llvm/README.md b/pkgs/development/compilers/llvm/README.md
index 399669988641..9d6bc1773d97 100644
--- a/pkgs/development/compilers/llvm/README.md
+++ b/pkgs/development/compilers/llvm/README.md
@@ -74,7 +74,7 @@ We are making it use these variables.
 For the older LLVM versions, these patches live in https://github.com/Ericson2314/llvm-project branches `split-prefix`.
 Instead of applying the patches to the worktree per the above instructions, one can checkout those directly and rebase those instead.
 
-For newer LLVM versions, enough has has been upstreamed,
+For newer LLVM versions, enough has been upstreamed,
 (see https://reviews.llvm.org/differential/query/5UAfpj_9zHwY/ for my progress upstreaming),
 that I have just assembled new gnu-install-dirs patches from the remaining unmerged patches instead of rebasing from the prior LLVM's gnu install dirs patch.
 
