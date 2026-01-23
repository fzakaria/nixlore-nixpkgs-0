From: "Rens Oliemans" <hallo@rensoliemans.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc: fix path to manual as described in contributing
Date: Fri, 23 Jan 2026 09:36:34 +0000
Message-ID: <482988.patch.7e23356fcd4d@nixpkgs.nixlore.dev>
In-Reply-To: <482988@nixpkgs.nixlore.dev>
References: <482988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482988/commits/7e23356fcd4d9ce25cfeedf12b3e5b21cfdd07d7
X-GitHub-Login: RensOliemans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/contributing-to-this-manual.chapter.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/contributing-to-this-manual.chapter.md b/nixos/doc/manual/contributing-to-this-manual.chapter.md
index bf8aea99efef..19549c32f277 100644
--- a/nixos/doc/manual/contributing-to-this-manual.chapter.md
+++ b/nixos/doc/manual/contributing-to-this-manual.chapter.md
@@ -7,7 +7,7 @@ You can quickly check your edits with the following:
 
 ```ShellSession
 $ cd /path/to/nixpkgs
-$ $EDITOR doc/nixos/manual/... # edit the manual
+$ $EDITOR nixos/doc/manual/... # edit the manual
 $ nix-build nixos/release.nix -A manual.x86_64-linux
 ```
 
