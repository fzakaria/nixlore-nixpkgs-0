From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers/team-list: add emily to LLVM
Date: Sun, 07 Sep 2025 23:46:27 +0000
Message-ID: <441070.patch.1a783a44ca03@nixpkgs.nixlore.dev>
In-Reply-To: <441070@nixpkgs.nixlore.dev>
References: <441070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441070/commits/1a783a44ca0355300b43358f5781ae035acd8a00
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has been de facto the case for a while now anyway, given
its inseparability from my `stdenv` and Darwin team roles,
especially after <https://github.com/NixOS/nixpkgs/pull/354107> and
<https://github.com/NixOS/nixpkgs/pull/440273>. Might as well make
sure I don’t miss pings, although I can’t promise I’ll be able
to proactively review stuff that falls outside the scope that matters
to me.
---
 maintainers/team-list.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 214e15b709af..e34a9ad89c0a 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -736,6 +736,7 @@ with lib.maintainers;
   llvm = {
     members = [
       dtzWill
+      emily
       ericson2314
       lovek323
       qyliss
