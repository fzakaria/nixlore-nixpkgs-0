From: "dramforever" <dramforever@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] muvm: Add socat to PATH for pulseaudio forwarding
Date: Tue, 23 Dec 2025 08:36:06 +0000
Message-ID: <473523.patch.e895bc7da0ec@nixpkgs.nixlore.dev>
In-Reply-To: <473523@nixpkgs.nixlore.dev>
References: <473523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473523/commits/e895bc7da0ecb6c6e98c93ea19f80f52f7111b3d
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/muvm/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/mu/muvm/package.nix b/pkgs/by-name/mu/muvm/package.nix
index 09e92b4bdee4..2c85e4a7eff3 100644
--- a/pkgs/by-name/mu/muvm/package.nix
+++ b/pkgs/by-name/mu/muvm/package.nix
@@ -6,6 +6,7 @@
   libkrun,
   passt,
   dhcpcd,
+  socat,
   systemd,
   udev,
   pkg-config,
@@ -40,6 +41,7 @@ let
       [
         dhcpcd
         passt
+        socat
         (placeholder "out")
       ]
       ++ lib.optionals stdenv.hostPlatform.isAarch64 [ fex ]
