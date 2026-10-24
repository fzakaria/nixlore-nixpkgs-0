From: "Faeiz Mahrus" <faeizmahrus@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] noto-fonts-cjk-serif: ship fontconfig configuration files
Date: Sat, 24 Oct 2026 19:25:51 +0000
Message-ID: <578451.patch.3d42aed796c8@nixpkgs.nixlore.dev>
In-Reply-To: <578451@nixpkgs.nixlore.dev>
References: <578451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578451/commits/3d42aed796c89c8477489dfb6139a11d53909362
X-GitHub-Login: ScatteredCognition
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity
---
 .../conf.d/65-0-noto-serif-cjk-fonts.conf     | 166 ++++++++++++++++++
 .../conf.d/65-noto-serif-cjk-fonts.conf       | 112 ++++++++++++
 .../no/noto-fonts-cjk-serif/package.nix       |   1 +
 3 files changed, 279 insertions(+)
 create mode 100644 pkgs/by-name/no/noto-fonts-cjk-serif/conf.d/65-0-noto-serif-cjk-fonts.conf
 create mode 100644 pkgs/by-name/no/noto-fonts-cjk-serif/conf.d/65-noto-serif-cjk-fonts.conf

diff --git a/pkgs/by-name/no/noto-fonts-cjk-serif/conf.d/65-0-noto-serif-cjk-fonts.conf b/pkgs/by-name/no/noto-fonts-cjk-serif/conf.d/65-0-noto-serif-cjk-fonts.conf
new file mode 100644
index 000000000000..81f696410ef4
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts-cjk-serif/conf.d/65-0-noto-serif-cjk-fonts.conf
@@ -0,0 +1,166 @@
+<?xml version="1.0"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang">
+      <string>ja</string>
+    </test>
+    <test name="family">
+      <string>serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Serif CJK JP</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Serif CJK JP</family>
+    <default>
+      <family>serif</family>
+    </default>
+  </alias>
+  <match>
+    <test name="lang">
+      <string>ko</string>
+    </test>
+    <test name="family">
+      <string>serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Serif CJK KR</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Serif CJK KR</family>
+    <default>
+      <family>serif</family>
+    </default>
+  </alias>
+  <match>
+    <test name="lang">
+      <string>zh-cn</string>
+    </test>
+    <test name="family">
+      <string>serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Serif CJK SC</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang">
+      <string>zh-sg</string>
+    </test>
+    <test name="family">
+      <string>serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Serif CJK SC</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Serif CJK SC</family>
+    <default>
+      <family>serif</family>
+    </default>
+  </alias>
+  <match>
+    <test name="lang">
+      <string>zh-tw</string>
+    </test>
+    <test name="family">
+      <string>serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Serif CJK TC</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang">
+      <string>cmn</string>
+    </test>
+    <test name="family">
+      <string>serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Serif CJK TC</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang">
+      <string>hak</string>
+    </test>
+    <test name="family">
+      <string>serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Serif CJK TC</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang">
+      <string>lzh</string>
+    </test>
+    <test name="family">
+      <string>serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Serif CJK TC</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang">
+      <string>nan</string>
+    </test>
+    <test name="family">
+      <string>serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Serif CJK TC</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Serif CJK TC</family>
+    <default>
+      <family>serif</family>
+    </default>
+  </alias>
+  <match>
+    <test name="lang">
+      <string>zh-hk</string>
+    </test>
+    <test name="family">
+      <string>serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Serif CJK HK</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang">
+      <string>zh-mo</string>
+    </test>
+    <test name="family">
+      <string>serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Serif CJK HK</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang">
+      <string>yue</string>
+    </test>
+    <test name="family">
+      <string>serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Serif CJK HK</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Serif CJK HK</family>
+    <default>
+      <family>serif</family>
+    </default>
+  </alias>
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts-cjk-serif/conf.d/65-noto-serif-cjk-fonts.conf b/pkgs/by-name/no/noto-fonts-cjk-serif/conf.d/65-noto-serif-cjk-fonts.conf
new file mode 100644
index 000000000000..6a929d73d706
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts-cjk-serif/conf.d/65-noto-serif-cjk-fonts.conf
@@ -0,0 +1,112 @@
+<?xml version="1.0"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+<match target="scan">
+  <test name="family">
+    <string>Noto Serif CJK SC</string>
+  </test>
+  <edit name="lang" mode="assign">
+    <minus>
+      <name>lang</name>
+      <langset>
+        <string>ja</string>
+        <string>ko</string>
+        <string>zh-hk</string>
+        <string>zh-mo</string>
+        <string>zh-tw</string>
+        <string>cmn</string>
+        <string>hak</string>
+        <string>lzh</string>
+        <string>nan</string>
+        <string>yue</string>
+      </langset>
+    </minus>
+  </edit>
+</match>
+<match target="scan">
+  <test name="family">
+    <string>Noto Serif CJK TC</string>
+  </test>
+  <edit name="lang" mode="assign">
+    <minus>
+      <name>lang</name>
+      <langset>
+        <string>ja</string>
+        <string>ko</string>
+        <string>zh-cn</string>
+        <string>zh-hk</string>
+        <string>zh-mo</string>
+        <string>zh-sg</string>
+        <string>yue</string>
+      </langset>
+    </minus>
+  </edit>
+</match>
+<match target="scan">
+  <test name="family">
+    <string>Noto Serif CJK HK</string>
+  </test>
+  <edit name="lang" mode="assign">
+    <minus>
+      <name>lang</name>
+      <langset>
+        <string>ja</string>
+        <string>ko</string>
+        <string>zh-cn</string>
+        <string>zh-sg</string>
+        <string>zh-tw</string>
+        <string>cmn</string>
+        <string>hak</string>
+        <string>lzh</string>
+        <string>nan</string>
+      </langset>
+    </minus>
+  </edit>
+</match>
+<match target="scan">
+  <test name="family">
+    <string>Noto Serif CJK JP</string>
+  </test>
+  <edit name="lang" mode="assign">
+    <minus>
+      <name>lang</name>
+      <langset>
+        <string>ko</string>
+        <string>zh-cn</string>
+        <string>zh-hk</string>
+        <string>zh-mo</string>
+        <string>zh-sg</string>
+        <string>zh-tw</string>
+        <string>cmn</string>
+        <string>hak</string>
+        <string>lzh</string>
+        <string>nan</string>
+        <string>yue</string>
+      </langset>
+    </minus>
+  </edit>
+</match>
+<match target="scan">
+  <test name="family">
+    <string>Noto Serif CJK KR</string>
+  </test>
+  <edit name="lang" mode="assign">
+    <minus>
+      <name>lang</name>
+      <langset>
+        <string>ja</string>
+        <string>zh-cn</string>
+        <string>zh-hk</string>
+        <string>zh-mo</string>
+        <string>zh-sg</string>
+        <string>zh-tw</string>
+        <string>cmn</string>
+        <string>hak</string>
+        <string>lzh</string>
+        <string>nan</string>
+        <string>yue</string>
+      </langset>
+    </minus>
+  </edit>
+</match>
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts-cjk-serif/package.nix b/pkgs/by-name/no/noto-fonts-cjk-serif/package.nix
index 56a476a68165..5cf4ba00b40e 100644
--- a/pkgs/by-name/no/noto-fonts-cjk-serif/package.nix
+++ b/pkgs/by-name/no/noto-fonts-cjk-serif/package.nix
@@ -28,6 +28,7 @@ stdenvNoCC.mkDerivation rec {
     in
     ''
       install -m444 -Dt $out/share/fonts/opentype/noto-cjk ${font-path}
+      install -Dm444 -t $out/etc/fonts/conf.d ${./conf.d}/*.conf
     '';
 
   passthru.tests.noto-fonts = nixosTests.noto-fonts;
