From: "Faeiz Mahrus" <faeizmahrus@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] noto-fonts-cjk-sans: ship fontconfig configuration files
Date: Sat, 24 Oct 2026 19:25:50 +0000
Message-ID: <578451.patch.af37782992e1@nixpkgs.nixlore.dev>
In-Reply-To: <578451@nixpkgs.nixlore.dev>
References: <578451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578451/commits/af37782992e11a009854be08df759a1cebfc17e1
X-GitHub-Login: ScatteredCognition
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity
---
 .../conf.d/65-0-noto-sans-cjk-fonts.conf      | 166 ++++++++++++++++++
 .../conf.d/65-0-noto-sans-mono-cjk-fonts.conf | 166 ++++++++++++++++++
 .../conf.d/65-noto-sans-cjk-fonts.conf        | 112 ++++++++++++
 .../conf.d/65-noto-sans-cjk-mono-fonts.conf   | 112 ++++++++++++
 .../no/noto-fonts-cjk-sans/package.nix        |   1 +
 5 files changed, 557 insertions(+)
 create mode 100644 pkgs/by-name/no/noto-fonts-cjk-sans/conf.d/65-0-noto-sans-cjk-fonts.conf
 create mode 100644 pkgs/by-name/no/noto-fonts-cjk-sans/conf.d/65-0-noto-sans-mono-cjk-fonts.conf
 create mode 100644 pkgs/by-name/no/noto-fonts-cjk-sans/conf.d/65-noto-sans-cjk-fonts.conf
 create mode 100644 pkgs/by-name/no/noto-fonts-cjk-sans/conf.d/65-noto-sans-cjk-mono-fonts.conf

diff --git a/pkgs/by-name/no/noto-fonts-cjk-sans/conf.d/65-0-noto-sans-cjk-fonts.conf b/pkgs/by-name/no/noto-fonts-cjk-sans/conf.d/65-0-noto-sans-cjk-fonts.conf
new file mode 100644
index 000000000000..d0df4fb15c0e
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts-cjk-sans/conf.d/65-0-noto-sans-cjk-fonts.conf
@@ -0,0 +1,166 @@
+<?xml version="1.0"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang">
+      <string>ja</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans CJK JP</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans CJK JP</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+  <match>
+    <test name="lang">
+      <string>ko</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans CJK KR</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans CJK KR</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+  <match>
+    <test name="lang">
+      <string>zh-cn</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans CJK SC</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang">
+      <string>zh-sg</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans CJK SC</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans CJK SC</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+  <match>
+    <test name="lang">
+      <string>zh-tw</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans CJK TC</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang">
+      <string>cmn</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans CJK TC</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang">
+      <string>hak</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans CJK TC</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang">
+      <string>lzh</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans CJK TC</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang">
+      <string>nan</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans CJK TC</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans CJK TC</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+  <match>
+    <test name="lang">
+      <string>zh-hk</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans CJK HK</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang">
+      <string>zh-mo</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans CJK HK</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang">
+      <string>yue</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans CJK HK</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans CJK HK</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts-cjk-sans/conf.d/65-0-noto-sans-mono-cjk-fonts.conf b/pkgs/by-name/no/noto-fonts-cjk-sans/conf.d/65-0-noto-sans-mono-cjk-fonts.conf
new file mode 100644
index 000000000000..07e7207413f1
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts-cjk-sans/conf.d/65-0-noto-sans-mono-cjk-fonts.conf
@@ -0,0 +1,166 @@
+<?xml version="1.0"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang">
+      <string>ja</string>
+    </test>
+    <test name="family">
+      <string>monospace</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Mono CJK JP</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Mono CJK JP</family>
+    <default>
+      <family>monospace</family>
+    </default>
+  </alias>
+  <match>
+    <test name="lang">
+      <string>ko</string>
+    </test>
+    <test name="family">
+      <string>monospace</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Mono CJK KR</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Mono CJK KR</family>
+    <default>
+      <family>monospace</family>
+    </default>
+  </alias>
+  <match>
+    <test name="lang">
+      <string>zh-cn</string>
+    </test>
+    <test name="family">
+      <string>monospace</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Mono CJK SC</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang">
+      <string>zh-sg</string>
+    </test>
+    <test name="family">
+      <string>monospace</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Mono CJK SC</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Mono CJK SC</family>
+    <default>
+      <family>monospace</family>
+    </default>
+  </alias>
+  <match>
+    <test name="lang">
+      <string>zh-tw</string>
+    </test>
+    <test name="family">
+      <string>monospace</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Mono CJK TC</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang">
+      <string>cmn</string>
+    </test>
+    <test name="family">
+      <string>monospace</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Mono CJK TC</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang">
+      <string>hak</string>
+    </test>
+    <test name="family">
+      <string>monospace</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Mono CJK TC</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang">
+      <string>lzh</string>
+    </test>
+    <test name="family">
+      <string>monospace</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Mono CJK TC</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang">
+      <string>nan</string>
+    </test>
+    <test name="family">
+      <string>monospace</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Mono CJK TC</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Mono CJK TC</family>
+    <default>
+      <family>monospace</family>
+    </default>
+  </alias>
+  <match>
+    <test name="lang">
+      <string>zh-hk</string>
+    </test>
+    <test name="family">
+      <string>monospace</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Mono CJK HK</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang">
+      <string>zh-mo</string>
+    </test>
+    <test name="family">
+      <string>monospace</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Mono CJK HK</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang">
+      <string>yue</string>
+    </test>
+    <test name="family">
+      <string>monospace</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Mono CJK HK</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Mono CJK HK</family>
+    <default>
+      <family>monospace</family>
+    </default>
+  </alias>
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts-cjk-sans/conf.d/65-noto-sans-cjk-fonts.conf b/pkgs/by-name/no/noto-fonts-cjk-sans/conf.d/65-noto-sans-cjk-fonts.conf
new file mode 100644
index 000000000000..e5ac1bb1252b
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts-cjk-sans/conf.d/65-noto-sans-cjk-fonts.conf
@@ -0,0 +1,112 @@
+<?xml version="1.0"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+<match target="scan">
+  <test name="family">
+    <string>Noto Sans CJK SC</string>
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
+    <string>Noto Sans CJK TC</string>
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
+    <string>Noto Sans CJK HK</string>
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
+    <string>Noto Sans CJK JP</string>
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
+    <string>Noto Sans CJK KR</string>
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
diff --git a/pkgs/by-name/no/noto-fonts-cjk-sans/conf.d/65-noto-sans-cjk-mono-fonts.conf b/pkgs/by-name/no/noto-fonts-cjk-sans/conf.d/65-noto-sans-cjk-mono-fonts.conf
new file mode 100644
index 000000000000..cdcfb20fbb2b
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts-cjk-sans/conf.d/65-noto-sans-cjk-mono-fonts.conf
@@ -0,0 +1,112 @@
+<?xml version="1.0"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+<match target="scan">
+  <test name="family">
+    <string>Noto Sans Mono CJK SC</string>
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
+    <string>Noto Sans Mono CJK TC</string>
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
+    <string>Noto Sans Mono CJK HK</string>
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
+    <string>Noto Sans Mono CJK JP</string>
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
+    <string>Noto Sans Mono CJK KR</string>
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
diff --git a/pkgs/by-name/no/noto-fonts-cjk-sans/package.nix b/pkgs/by-name/no/noto-fonts-cjk-sans/package.nix
index 7cf021a402ed..c782e0b5fe27 100644
--- a/pkgs/by-name/no/noto-fonts-cjk-sans/package.nix
+++ b/pkgs/by-name/no/noto-fonts-cjk-sans/package.nix
@@ -28,6 +28,7 @@ stdenvNoCC.mkDerivation rec {
     in
     ''
       install -m444 -Dt $out/share/fonts/opentype/noto-cjk ${font-path}
+      install -Dm444 -t $out/etc/fonts/conf.d ${./conf.d}/*.conf
     '';
 
   passthru.tests.noto-fonts = nixosTests.noto-fonts;
