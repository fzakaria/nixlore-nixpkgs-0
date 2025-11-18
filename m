From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] {swt,tuxguitar}: several small fixes
Date: Tue, 18 Nov 2025 16:02:59 +0000
Message-ID: <462254.c3548376678@nixpkgs.nixlore.dev>
In-Reply-To: <462254@nixpkgs.nixlore.dev>
References: <462254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462254#issuecomment-3548376678
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 462254`
Commit: `c39d27632fe6070b26b1e5270b75380d9af0de99`

---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- ipscan (angryipscanner)
- biglybt
- dataexplorer
- swt
- tuxguitar

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tuxguitar

  :white_check_mark: 2 packages built:

- biglybt
- swt

---
### `x86_64-darwin`

  :x: 2 packages failed to build:

- biglybt
- swt

---
### `aarch64-darwin`

  :x: 3 packages failed to build:

- biglybt
- swt
- tuxguitar

---

Error logs: `x86_64-darwin`

swt
<pre>Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
java.nio.file.NoSuchFileException: ../swt.jar
        at java.base/sun.nio.fs.UnixException.translateToIOException(UnixException.java:92)
        at java.base/sun.nio.fs.UnixException.rethrowAsIOException(UnixException.java:106)
        at java.base/sun.nio.fs.UnixException.rethrowAsIOException(UnixException.java:111)
        at java.base/sun.nio.fs.UnixFileAttributeViews$Basic.readAttributes(UnixFileAttributeViews.java:55)
        at java.base/sun.nio.fs.UnixFileSystemProvider.readAttributes(UnixFileSystemProvider.java:171)
        at java.base/java.nio.file.Files.readAttributes(Files.java:1854)
        at java.base/java.util.zip.ZipFile$Source.get(ZipFile.java:1445)
        at java.base/java.util.zip.ZipFile$CleanableResource.&lt;init&gt;(ZipFile.java:724)
        at java.base/java.util.zip.ZipFile.&lt;init&gt;(ZipFile.java:251)
        at java.base/java.util.zip.ZipFile.&lt;init&gt;(ZipFile.java:180)
        at java.base/java.util.zip.ZipFile.&lt;init&gt;(ZipFile.java:151)
        at jdk.jartool/sun.tools.jar.Main.extract(Main.java:1405)
        at jdk.jartool/sun.tools.jar.Main.run(Main.java:389)
        at jdk.jartool/sun.tools.jar.Main.main(Main.java:1700)</pre>

---

Error logs: `aarch64-darwin`

swt
<pre>Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
java.nio.file.NoSuchFileException: ../swt.jar
        at java.base/sun.nio.fs.UnixException.translateToIOException(UnixException.java:92)
        at java.base/sun.nio.fs.UnixException.rethrowAsIOException(UnixException.java:106)
        at java.base/sun.nio.fs.UnixException.rethrowAsIOException(UnixException.java:111)
        at java.base/sun.nio.fs.UnixFileAttributeViews$Basic.readAttributes(UnixFileAttributeViews.java:55)
        at java.base/sun.nio.fs.UnixFileSystemProvider.readAttributes(UnixFileSystemProvider.java:171)
        at java.base/java.nio.file.Files.readAttributes(Files.java:1854)
        at java.base/java.util.zip.ZipFile$Source.get(ZipFile.java:1445)
        at java.base/java.util.zip.ZipFile$CleanableResource.&lt;init&gt;(ZipFile.java:724)
        at java.base/java.util.zip.ZipFile.&lt;init&gt;(ZipFile.java:251)
        at java.base/java.util.zip.ZipFile.&lt;init&gt;(ZipFile.java:180)
        at java.base/java.util.zip.ZipFile.&lt;init&gt;(ZipFile.java:151)
        at jdk.jartool/sun.tools.jar.Main.extract(Main.java:1405)
        at jdk.jartool/sun.tools.jar.Main.run(Main.java:389)
        at jdk.jartool/sun.tools.jar.Main.main(Main.java:1700)</pre>
