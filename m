From: "Aaron VerDow" <aaron@verdow.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] huestacean: init at 2.6
Date: Sun, 07 Sep 2025 19:19:57 +0000
Message-ID: <441017.patch.1572ba0f6d59@nixpkgs.nixlore.dev>
In-Reply-To: <441017@nixpkgs.nixlore.dev>
References: <441017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441017/commits/1572ba0f6d597cc3a5fe1edd83fa712ca38d9b78
X-GitHub-Login: AaronVerDow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hu/huestacean/huestacean.png | Bin 0 -> 17481 bytes
 pkgs/by-name/hu/huestacean/package.nix    |  84 ++++++++++++++++++++++
 2 files changed, 84 insertions(+)
 create mode 100644 pkgs/by-name/hu/huestacean/huestacean.png
 create mode 100644 pkgs/by-name/hu/huestacean/package.nix

diff --git a/pkgs/by-name/hu/huestacean/huestacean.png b/pkgs/by-name/hu/huestacean/huestacean.png
new file mode 100644
index 0000000000000000000000000000000000000000..f3720b316573afe9a07042a6ca96b2869b177647
GIT binary patch
literal 17481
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

literal 0
HcmV?d00001

diff --git a/pkgs/by-name/hu/huestacean/package.nix b/pkgs/by-name/hu/huestacean/package.nix
new file mode 100644
index 000000000000..896560033eb7
--- /dev/null
+++ b/pkgs/by-name/hu/huestacean/package.nix
@@ -0,0 +1,84 @@
+{
+  stdenv,
+  lib,
+  fetchgit,
+  cmake,
+  libsForQt5,
+  libGL,
+  libX11,
+  libXext,
+  libXinerama,
+  libXfixes,
+  libXtst,
+  perl,
+}:
+
+stdenv.mkDerivation {
+  pname = "huestacean";
+  version = "2.6";
+
+  src = fetchgit {
+    url = "https://github.com/BradyBrenot/huestacean.git";
+    rev = "24da9fff3584f1453ef8bc032a26774e3ac8ea5a";
+    sha256 = "1cw9adid6m5cbx3xy14mhr445igsnmbw4anf204k93hgpwl4l5y2";
+    fetchSubmodules = true;
+  };
+
+  dontUseQmakeConfigure = true;
+
+  nativeBuildInputs = [
+    cmake
+    perl
+    libsForQt5.qt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    libsForQt5.qt5.qtbase
+    libsForQt5.qt5.qtquickcontrols2
+    libGL
+    libX11
+    libXext
+    libXinerama
+    libXfixes
+    libXtst
+  ];
+
+  buildCommand = ''
+        cp -r $src/* ./
+        mkdir build
+        cd build
+        cmake ..
+        make huestacean
+
+        mkdir -p $out/bin
+        cp huestacean $out/bin/huestacean
+        wrapQtApp $out/bin/huestacean
+
+        # Create desktop file
+        mkdir -p $out/share/applications
+        cat > $out/share/applications/huestacean.desktop << EOF
+    [Desktop Entry]
+    Name=Huestacean
+    Comment=Philips Hue Light Sync
+    Exec=huestacean
+    Icon=huestacean
+    Terminal=false
+    Type=Application
+    EOF
+
+        # Copy icon to share directory
+        mkdir -p $out/share/icons
+        cp ${./huestacean.png} $out/share/icons/huestacean.png
+  '';
+
+  meta = {
+    description = "Philips Hue control app for desktop with screen syncing";
+    homepage = "https://huestacean.com/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      averdow
+    ];
+    mainProgram = "huestacean";
+  };
+
+}
