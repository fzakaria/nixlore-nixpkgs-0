From: "Gerg-L" <GregLeyda@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc/x-windows: remove outdated comment about modesetting
Date: Sun, 26 Apr 2026 18:54:52 +0000
Message-ID: <513762.patch.6607b9bf9b98@nixpkgs.nixlore.dev>
In-Reply-To: <513762@nixpkgs.nixlore.dev>
References: <513762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513762/commits/6607b9bf9b98a6fcdc10b48b33e4adb652a42237
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/configuration/x-windows.chapter.md | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/nixos/doc/manual/configuration/x-windows.chapter.md b/nixos/doc/manual/configuration/x-windows.chapter.md
index ab0f50166333..8986bcdf3096 100644
--- a/nixos/doc/manual/configuration/x-windows.chapter.md
+++ b/nixos/doc/manual/configuration/x-windows.chapter.md
@@ -179,12 +179,6 @@ to set one. The recommended configuration for modern systems is:
 ```nix
 { services.xserver.videoDrivers = [ "modesetting" ]; }
 ```
-::: {.note}
-The `modesetting` driver doesn't currently provide a `TearFree` option (this
-will become available in an upcoming X.org release), So, without using a
-compositor (for example, see [](#opt-services.picom.enable)) you will
-experience screen tearing.
-:::
 
 If you experience screen tearing no matter what, this configuration was
 reported to resolve the issue:
