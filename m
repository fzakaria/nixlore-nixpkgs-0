From: "Nadir Ishiguro" <23151917+nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] plakar: add nadir-ishiguro to maintainers
Date: Fri, 03 Jul 2026 11:30:50 +0000
Message-ID: <538094.patch.2a85e9d63c98@nixpkgs.nixlore.dev>
In-Reply-To: <538094@nixpkgs.nixlore.dev>
References: <538094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538094/commits/2a85e9d63c982557f5cabab6dc7bc21a5ebbc6f7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6c0230116b8c9baabdc1dfec5e9b93b9e75a9fe9)
---
 pkgs/by-name/pl/plakar/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pl/plakar/package.nix b/pkgs/by-name/pl/plakar/package.nix
index 40aa2121fd10..1754b9420be0 100644
--- a/pkgs/by-name/pl/plakar/package.nix
+++ b/pkgs/by-name/pl/plakar/package.nix
@@ -56,6 +56,7 @@ buildGo125Module (finalAttrs: {
     maintainers = with lib.maintainers; [
       heph2
       qbit
+      nadir-ishiguro
     ];
   };
 })
