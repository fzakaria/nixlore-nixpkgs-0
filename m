From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] upower-notify: mark as unfree due to no license
Date: Fri, 11 Sep 2026 01:03:59 +0000
Message-ID: <562057.patch.f7d762074396@nixpkgs.nixlore.dev>
In-Reply-To: <562057@nixpkgs.nixlore.dev>
References: <562057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562057/commits/f7d76207439692800befcaf797cf63d439967b94
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/up/upower-notify/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/up/upower-notify/package.nix b/pkgs/by-name/up/upower-notify/package.nix
index e634e0268f70..3f8fa3edf8ac 100644
--- a/pkgs/by-name/up/upower-notify/package.nix
+++ b/pkgs/by-name/up/upower-notify/package.nix
@@ -29,5 +29,6 @@ buildGoModule {
     mainProgram = "upower-notify";
     homepage = "https://github.com/omeid/upower-notify";
     maintainers = with lib.maintainers; [ kamilchm ];
+    license = lib.licenses.unfree;
   };
 }
