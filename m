From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linux_libre: mark as broken
Date: Tue, 30 Sep 2025 19:17:30 +0000
Message-ID: <447563.patch.9642439d3c64@nixpkgs.nixlore.dev>
In-Reply-To: <447563@nixpkgs.nixlore.dev>
References: <447563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447563/commits/9642439d3c648767096fcb8208e43655e230598e
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- First broken build 2025-06-11 15:46:53
- This build 2025-09-27 09:45:36
---
 pkgs/top-level/linux-kernels.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index abdb7988cfc9..8cf6d996799c 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -282,7 +282,7 @@ in
           ];
         };
 
-        linux_libre = deblobKernel packageAliases.linux_default.kernel;
+        linux_libre = markBroken (deblobKernel packageAliases.linux_default.kernel);
 
         linux_latest_libre = markBroken (deblobKernel packageAliases.linux_latest.kernel);
 
