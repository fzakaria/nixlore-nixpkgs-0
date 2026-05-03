From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] sonic-lineup: fix qt wrapping
Date: Sun, 03 May 2026 06:34:02 +0000
Message-ID: <516046.patch.59b64b4411e0@nixpkgs.nixlore.dev>
In-Reply-To: <516046@nixpkgs.nixlore.dev>
References: <516046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516046/commits/59b64b4411e0f85f6eafad2a647907bc79841227
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sonic-lineup/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/so/sonic-lineup/package.nix b/pkgs/by-name/so/sonic-lineup/package.nix
index b506c4ad8ba7..f8aa538eeac4 100644
--- a/pkgs/by-name/so/sonic-lineup/package.nix
+++ b/pkgs/by-name/so/sonic-lineup/package.nix
@@ -63,6 +63,8 @@ stdenv.mkDerivation (finalAttrs: {
     libfishsound
     libid3tag
     libjack2
+    libsForQt5.qtbase
+    libsForQt5.qtsvg
     liblo
     libmad
     liboggz
