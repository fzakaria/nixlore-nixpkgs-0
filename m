From: "Gregory Power" <31050507+gregorywaynepower@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update ipp-usb service configuration options
Date: Tue, 03 Nov 2026 02:29:45 +0000
Message-ID: <582520.patch.7afd8635c505@nixpkgs.nixlore.dev>
In-Reply-To: <582520@nixpkgs.nixlore.dev>
References: <582520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582520/commits/7afd8635c50562a82512fdd63ed1fc58a41ff9cd
X-GitHub-Login: gregorywaynepower
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/printing/ipp-usb.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/printing/ipp-usb.nix b/nixos/modules/services/printing/ipp-usb.nix
index 0db2714cbc9a..2323290935e7 100644
--- a/nixos/modules/services/printing/ipp-usb.nix
+++ b/nixos/modules/services/printing/ipp-usb.nix
@@ -62,8 +62,9 @@
     services.avahi = {
       enable = true;
       publish = {
-        enable = true;
-        userServices = true;
+        disable-publishing = false;
+        disable-user-service-publishing = false;
+        publish-addresses = true;
       };
     };
     # enable printing and scanning by default, but not required.
