From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lxqt.liblxqt: enable strictDeps and structuredAttrs
Date: Sun, 06 Dec 2026 14:57:35 +0000
Message-ID: <598332.patch.9ac58190b9f6@nixpkgs.nixlore.dev>
In-Reply-To: <598332@nixpkgs.nixlore.dev>
References: <598332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598332/commits/9ac58190b9f68d662f32161ad642f843bdeaca8d
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/lxqt/liblxqt/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/desktops/lxqt/liblxqt/default.nix b/pkgs/desktops/lxqt/liblxqt/default.nix
index 16e31380d797..70e9685af4c9 100644
--- a/pkgs/desktops/lxqt/liblxqt/default.nix
+++ b/pkgs/desktops/lxqt/liblxqt/default.nix
@@ -25,6 +25,9 @@ stdenv.mkDerivation rec {
     hash = "sha256-+ItOg28aavjXdv2QFreZbhKoPUJH6s32ixBB83YeCPM=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
     lxqt-build-tools
