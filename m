From: "Yarny0" <41838844+Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zoom-us: drop maintainer yarny (=myself)
Date: Sun, 12 Apr 2026 09:37:17 +0000
Message-ID: <509222.patch.ac8206b02052@nixpkgs.nixlore.dev>
In-Reply-To: <509222@nixpkgs.nixlore.dev>
References: <509222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509222/commits/ac8206b020529fd1acd463c89633e1215cae44dd
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My access to a zoom license will disappear in near future.
I will occasinally use this package
and will contribute if there is anything I can develop.
But if any problems come up, I probably cannot test much.
---
 pkgs/by-name/zo/zoom-us/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/zo/zoom-us/package.nix b/pkgs/by-name/zo/zoom-us/package.nix
index c753ab810e77..d811819729b7 100644
--- a/pkgs/by-name/zo/zoom-us/package.nix
+++ b/pkgs/by-name/zo/zoom-us/package.nix
@@ -148,7 +148,6 @@ let
       maintainers = with lib.maintainers; [
         philiptaron
         ryan4yin
-        yarny
       ];
       mainProgram = "zoom";
     };
