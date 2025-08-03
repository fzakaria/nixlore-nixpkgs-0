From: "Oliver Smith" <ollieparanoid@postmarketos.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 056/100] Docs: README: update mobile description
Date: Sun, 03 Aug 2025 13:22:18 +0000
Message-ID: <430636.patch.a8c4cfab78b1@nixpkgs.nixlore.dev>
In-Reply-To: <430636@nixpkgs.nixlore.dev>
References: <430636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430636/commits/a8c4cfab78b13cec5f20c9488996dfb7f2927e46
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ca/calamares-nixos-extensions/src/README.md        | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/README.md b/pkgs/by-name/ca/calamares-nixos-extensions/src/README.md
index 522d8631128a..132ca81d276f 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/README.md
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/README.md
@@ -172,9 +172,13 @@ phase).
 
 - [mobile](modules/mobile/CMakeLists.txt) is a QML **view** that
   takes over a number of other view steps. It is specific to
-  mobile phone use, possibly specific to PostmarketOS. It does
-  a number of "welcome to your new phone" things, e.g.
-  with PostmarketOS installed on a PinePhone.
+  mobile phone use, and as of writing used by
+  [postmarketOS](https://postmarketos.org) and
+  [Mobian](https://mobian-project.org/).  Among other things, it
+  allows to set up full disk encryption and to configure the
+  default user's password.  Read the
+  [on-device installer](https://wiki.postmarketos.org/wiki/On-device_installer)
+  article for more information.
 
 ### CMake Preparation
 
