From: "RoGreat" <roguegreat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] amethyst-mod-manager-unfree: no auto update
Date: Sat, 02 May 2026 12:14:52 +0000
Message-ID: <515858.patch.6fec09ba4b34@nixpkgs.nixlore.dev>
In-Reply-To: <515858@nixpkgs.nixlore.dev>
References: <515858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515858/commits/6fec09ba4b341b715e3fadc203578643c7f82d24
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amethyst-mod-manager-unfree/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/am/amethyst-mod-manager-unfree/package.nix b/pkgs/by-name/am/amethyst-mod-manager-unfree/package.nix
index 1a7cc5227794..f6077893985e 100644
--- a/pkgs/by-name/am/amethyst-mod-manager-unfree/package.nix
+++ b/pkgs/by-name/am/amethyst-mod-manager-unfree/package.nix
@@ -1,3 +1,4 @@
+# nixpkgs-update: no auto update
 {
   _7zz-rar,
   amethyst-mod-manager,
