From: "Andreas Wendleder" <andreas.wendleder@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] boost: boost191 -> boost192
Date: Wed, 07 Oct 2026 16:38:46 +0000
Message-ID: <571409.patch.4c9862c56865@nixpkgs.nixlore.dev>
In-Reply-To: <571409@nixpkgs.nixlore.dev>
References: <571409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571409/commits/4c9862c568655c483e9d7ce8180f01cf9de6e82e
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not built locally; this is a large rebuild. Motivated by a GCC 16
miscompilation of Boost.JSON 1.91's array allocator (segfaults
openroad's dbSta cell-usage report, breaking librelane); fixed
upstream in 1.92.

Assisted-by: Claude Code (claude-sonnet-5)
Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_015nagR3thVVbRLcqE9rSr6w
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 521a1d488ddd..831d499e6030 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5361,7 +5361,7 @@ with pkgs;
     boost192
     ;
 
-  boost = boost191;
+  boost = boost192;
 
   botanEsdm = botan3.override { withEsdm = true; };
 
