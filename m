From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/systems: remove redundant conditional
Date: Sat, 28 Mar 2026 23:08:20 +0000
Message-ID: <504534.patch.c9fd2f4d873f@nixpkgs.nixlore.dev>
In-Reply-To: <504534@nixpkgs.nixlore.dev>
References: <504534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504534/commits/c9fd2f4d873fe4ee3eb99233b2a997900da6fb84
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/platforms.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/lib/systems/platforms.nix b/lib/systems/platforms.nix
index d34eed4c38b9..e230888d9fcb 100644
--- a/lib/systems/platforms.nix
+++ b/lib/systems/platforms.nix
@@ -632,8 +632,6 @@ rec {
     else if platform.isPower64 then
       if platform.isLittleEndian then powernv else ppc64
 
-    else if platform.isLoongArch64 then
-      loongarch64-multiplatform
     else
       { };
 }
