From: "Nivayu" <nivalux@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.hid-fanatecff: add meta.broken
Date: Thu, 12 Feb 2026 17:17:29 +0000
Message-ID: <489855.patch.7c77fa5fb8f4@nixpkgs.nixlore.dev>
In-Reply-To: <489855@nixpkgs.nixlore.dev>
References: <489855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489855/commits/7c77fa5fb8f4a29cfcaaebb6a9118693be757953
X-GitHub-Login: Nivalux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/hid-fanatecff/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/hid-fanatecff/default.nix b/pkgs/os-specific/linux/hid-fanatecff/default.nix
index 9ccdb93cc322..2d2dd64c622e 100644
--- a/pkgs/os-specific/linux/hid-fanatecff/default.nix
+++ b/pkgs/os-specific/linux/hid-fanatecff/default.nix
@@ -52,5 +52,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [ rake5k ];
     platforms = lib.platforms.linux;
     mainProgram = "hid-fanatecff";
+    broken = lib.versionOlder kernel.version "6.1";
   };
 })
