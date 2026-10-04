From: "Andreas Wendleder" <andreas.wendleder@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] boost: boost191 -> boost192
Date: Sun, 04 Oct 2026 19:49:30 +0000
Message-ID: <570255.patch.902177add71a@nixpkgs.nixlore.dev>
In-Reply-To: <570255@nixpkgs.nixlore.dev>
References: <570255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570255/commits/902177add71a6d2084b3b0e64dee1ac12a0595c6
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
index be4cf9f56fa2..24e4b501446b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5383,7 +5383,7 @@ with pkgs;
     boost192
     ;
 
-  boost = boost191;
+  boost = boost192;
 
   botanEsdm = botan3.override { withEsdm = true; };
 
