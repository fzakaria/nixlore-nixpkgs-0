From: "Nadir Ishiguro" <23151917+nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pcloud: 2.3.0 -> 2.3.1
Date: Mon, 19 Oct 2026 11:22:01 +0000
Message-ID: <575959.patch.e4b8d71dda16@nixpkgs.nixlore.dev>
In-Reply-To: <575959@nixpkgs.nixlore.dev>
References: <575959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575959/commits/e4b8d71dda1656b73aeb2f6190a28c6be96fbe6c
X-GitHub-Login: nadir-ishiguro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream release notes:

> 2.3.1(19/10/2026)
> This release introduces timed pause options for synchronization, a convenient
> shortcut to my.pcloud.com in the Account tab, and various stability improvements
> and optimizations for a smoother, more reliable user experience.
---
 pkgs/by-name/pc/pcloud/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pc/pcloud/package.nix b/pkgs/by-name/pc/pcloud/package.nix
index cae3619d0626..72ef6f2a22f5 100644
--- a/pkgs/by-name/pc/pcloud/package.nix
+++ b/pkgs/by-name/pc/pcloud/package.nix
@@ -41,13 +41,13 @@
 
 let
   pname = "pcloud";
-  version = "2.3.0";
-  code = "XZrYdRJZLS6RF4kf6Jy6GFr4jqkc4S34Rlgy";
+  version = "2.3.1";
+  code = "XZtJmbJZp6YyRQOCSjbAwPVct6fTXJloyHhy";
 
   # Archive link's codes: https://www.pcloud.com/release-notes/linux.html
   src = fetchzip {
     url = "https://api.pcloud.com/getpubzip?code=${code}&filename=pcloud-${version}.zip";
-    hash = "sha256-aeZHTtqw7ml8k1GZt013WG3GFVXfIzGhEDdBKMkzpj4=";
+    hash = "sha256-MrEuAwKsGXHwTr7garKLN0OQYkqRji/RxN/DACKcLa0=";
   };
 
 in
