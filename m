From: "George Huebner" <george@feyor.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] usb-blaster-udev-rules: add usb-blaster iii
Date: Wed, 30 Sep 2026 23:46:58 +0000
Message-ID: <568817.patch.52177397d24b@nixpkgs.nixlore.dev>
In-Reply-To: <568817@nixpkgs.nixlore.dev>
References: <568817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568817/commits/52177397d24be3087f36fa3889c7bc6dc7e57f2f
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../us/usb-blaster-udev-rules/usb-blaster.rules       | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/us/usb-blaster-udev-rules/usb-blaster.rules b/pkgs/by-name/us/usb-blaster-udev-rules/usb-blaster.rules
index 0add604ee819..8c2d00dced3d 100644
--- a/pkgs/by-name/us/usb-blaster-udev-rules/usb-blaster.rules
+++ b/pkgs/by-name/us/usb-blaster-udev-rules/usb-blaster.rules
@@ -6,3 +6,14 @@ ATTRS{idVendor}=="09fb", ATTRS{idProduct}=="6003", TAG+="uaccess"
 # USB-Blaster II
 ATTRS{idVendor}=="09fb", ATTRS{idProduct}=="6010", TAG+="uaccess"
 ATTRS{idVendor}=="09fb", ATTRS{idProduct}=="6810", TAG+="uaccess"
+
+# USB-Blaster III
+ATTRS{idVendor}=="09fb", ATTRS{idProduct}=="6020", TAG+="uaccess"
+ATTRS{idVendor}=="09fb", ATTRS{idProduct}=="6022", TAG+="uaccess"
+ATTRS{idVendor}=="09fb", ATTRS{idProduct}=="6023", TAG+="uaccess"
+ATTRS{idVendor}=="09fb", ATTRS{idProduct}=="6024", TAG+="uaccess"
+ATTRS{idVendor}=="09fb", ATTRS{idProduct}=="6025", TAG+="uaccess"
+ATTRS{idVendor}=="09fb", ATTRS{idProduct}=="6026", TAG+="uaccess"
+ATTRS{idVendor}=="09fb", ATTRS{idProduct}=="602C", TAG+="uaccess"
+ATTRS{idVendor}=="09fb", ATTRS{idProduct}=="602D", TAG+="uaccess"
+ATTRS{idVendor}=="09fb", ATTRS{idProduct}=="602E", TAG+="uaccess"
