From: "nick-linux8" <nick.stationengineer@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] nixos/modules: add cups-v3 to module-list
Date: Thu, 02 Jul 2026 19:21:40 +0000
Message-ID: <537916.patch.ffc631e5706a@nixpkgs.nixlore.dev>
In-Reply-To: <537916@nixpkgs.nixlore.dev>
References: <537916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537916/commits/ffc631e5706aaae19c3f2997bc88d0d288b423a1
X-GitHub-Login: nick-linux8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 692b4462c928..f69862382375 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1486,6 +1486,7 @@
   ./services/networking/zerotierone.nix
   ./services/networking/znc/default.nix
   ./services/printing/cups-pdf.nix
+  ./services/printing/cups-v3.nix
   ./services/printing/cupsd.nix
   ./services/printing/ipp-usb.nix
   ./services/scheduling/atd.nix
