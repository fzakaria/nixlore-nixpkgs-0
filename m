From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] miniupnpd: add booxter as maintainer
Date: Fri, 25 Sep 2026 20:15:10 +0000
Message-ID: <566944.patch.94ffc354fcfb@nixpkgs.nixlore.dev>
In-Reply-To: <566944@nixpkgs.nixlore.dev>
References: <566944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566944/commits/94ffc354fcfb09e0f4d772ea054668895f99b8f3
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/miniupnpd.nix | 2 ++
 pkgs/by-name/mi/miniupnpd/package.nix           | 1 +
 2 files changed, 3 insertions(+)

diff --git a/nixos/modules/services/networking/miniupnpd.nix b/nixos/modules/services/networking/miniupnpd.nix
index 4b140c06d9f4..f3947559fa37 100644
--- a/nixos/modules/services/networking/miniupnpd.nix
+++ b/nixos/modules/services/networking/miniupnpd.nix
@@ -110,4 +110,6 @@ in
       };
     };
   };
+
+  meta.maintainers = pkgs.miniupnpd.meta.maintainers;
 }
diff --git a/pkgs/by-name/mi/miniupnpd/package.nix b/pkgs/by-name/mi/miniupnpd/package.nix
index 71b54b1b4707..f55b27a7ba18 100644
--- a/pkgs/by-name/mi/miniupnpd/package.nix
+++ b/pkgs/by-name/mi/miniupnpd/package.nix
@@ -86,6 +86,7 @@ stdenv.mkDerivation rec {
     description = "Daemon that implements the UPnP Internet Gateway Device (IGD) specification";
     platforms = lib.platforms.linux;
     license = lib.licenses.bsd3;
+    maintainers = [ lib.maintainers.booxter ];
     mainProgram = "miniupnpd";
   };
 }
