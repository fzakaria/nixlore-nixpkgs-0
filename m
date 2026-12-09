From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] prometheus-alertmanager: add maintainer
Date: Wed, 09 Dec 2026 03:39:38 +0000
Message-ID: <599683.patch.91b3629624c3@nixpkgs.nixlore.dev>
In-Reply-To: <599683@nixpkgs.nixlore.dev>
References: <599683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599683/commits/91b3629624c32d314357ac34180d0ec7d5da5adf
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-alertmanager/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pr/prometheus-alertmanager/package.nix b/pkgs/by-name/pr/prometheus-alertmanager/package.nix
index 652b3c306c05..ac389b464fc4 100644
--- a/pkgs/by-name/pr/prometheus-alertmanager/package.nix
+++ b/pkgs/by-name/pr/prometheus-alertmanager/package.nix
@@ -108,6 +108,7 @@ buildGoModule (finalAttrs: {
       fpletz
       globin
       Frostman
+      zowoq
     ];
   };
 })
