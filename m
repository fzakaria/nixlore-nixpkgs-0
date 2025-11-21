From: "provokateurin" <kate@provokateurin.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nextcloud31: 31.0.10 -> 31.0.11
Date: Fri, 21 Nov 2025 15:51:03 +0000
Message-ID: <463789.patch.eaa2113ccc9e@nixpkgs.nixlore.dev>
In-Reply-To: <463789@nixpkgs.nixlore.dev>
References: <463789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463789/commits/eaa2113ccc9ebb08b885ec5850c9c3a272ce949d
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e76bda116f59005f3ff0d73a09f7bff9c3e83a57)
---
 pkgs/servers/nextcloud/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
index 58f663ef50ca..29b93c5d7def 100644
--- a/pkgs/servers/nextcloud/default.nix
+++ b/pkgs/servers/nextcloud/default.nix
@@ -66,8 +66,8 @@ in
   };
 
   nextcloud31 = generic {
-    version = "31.0.10";
-    hash = "sha256-6FZxPwIo8+Ju6F72+ZFetNBYwNIYML1Y7l10K+3wpmk=";
+    version = "31.0.11";
+    hash = "sha256-iC95OquosB5ZgrZCJSJrMjcxUrv/HNLJLjMudJcLe8Y=";
     packages = nextcloud31Packages;
   };
 
