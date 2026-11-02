From: "Vladislav Grechannik" <vgrechannik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lutris: drop gtk2
Date: Mon, 02 Nov 2026 12:20:28 +0000
Message-ID: <582210.patch.7f22afb3cce0@nixpkgs.nixlore.dev>
In-Reply-To: <582210@nixpkgs.nixlore.dev>
References: <582210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582210/commits/7f22afb3cce067f755572b02badea85ac04179e3
X-GitHub-Login: VlaDexa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lutris/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/lu/lutris/package.nix b/pkgs/by-name/lu/lutris/package.nix
index 602022f0d529..7954101e98bc 100644
--- a/pkgs/by-name/lu/lutris/package.nix
+++ b/pkgs/by-name/lu/lutris/package.nix
@@ -253,7 +253,6 @@ buildFHSEnv {
       SDL2
       curl
       graphite2
-      gtk2
       gtk3
       udev
       ncurses
