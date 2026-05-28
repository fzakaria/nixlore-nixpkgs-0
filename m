From: =?utf-8?q?Kristoffer_Plagborg_Bak_S=C3=B8rensen?= <kristoffer.plagborgbak.soerensen@beumer.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-absorb: install nushell completion
Date: Thu, 28 May 2026 12:24:27 +0000
Message-ID: <525196.patch.ca49d349d853@nixpkgs.nixlore.dev>
In-Reply-To: <525196@nixpkgs.nixlore.dev>
References: <525196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525196/commits/ca49d349d853c01d1d9a6c3d4531b2ce2fb68010
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4b43c64139a50f349ecc3ce22070fd870c449fa2)
---
 pkgs/by-name/gi/git-absorb/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/git-absorb/package.nix b/pkgs/by-name/gi/git-absorb/package.nix
index 45946deb11e1..827fd5884dfc 100644
--- a/pkgs/by-name/gi/git-absorb/package.nix
+++ b/pkgs/by-name/gi/git-absorb/package.nix
@@ -42,7 +42,8 @@ rustPlatform.buildRustPackage rec {
     installShellCompletion --cmd git-absorb \
       --bash <($out/bin/git-absorb --gen-completions bash) \
       --fish <($out/bin/git-absorb --gen-completions fish) \
-      --zsh <($out/bin/git-absorb --gen-completions zsh)
+      --zsh <($out/bin/git-absorb --gen-completions zsh) \
+      --nushell <($out/bin/git-absorb --gen-completions nushell)
   '';
 
   meta = {
