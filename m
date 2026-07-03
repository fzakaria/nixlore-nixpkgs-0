From: "Nadir Ishiguro" <23151917+nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] plakar: add nadir-ishiguro to maintainers
Date: Fri, 03 Jul 2026 11:55:10 +0000
Message-ID: <538102.patch.b65b505a3512@nixpkgs.nixlore.dev>
In-Reply-To: <538102@nixpkgs.nixlore.dev>
References: <538102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538102/commits/b65b505a3512c84143168abad60fc5eac1202c67
X-GitHub-Login: nadir-ishiguro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6c0230116b8c9baabdc1dfec5e9b93b9e75a9fe9)
---
 pkgs/by-name/pl/plakar/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pl/plakar/package.nix b/pkgs/by-name/pl/plakar/package.nix
index 584908cb2aae..5ab016ca850e 100644
--- a/pkgs/by-name/pl/plakar/package.nix
+++ b/pkgs/by-name/pl/plakar/package.nix
@@ -53,6 +53,7 @@ buildGo125Module (finalAttrs: {
     maintainers = with lib.maintainers; [
       heph2
       qbit
+      nadir-ishiguro
     ];
   };
 })
