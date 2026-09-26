From: "no-ej" <no-ej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: portfolio: All Securities list is invisible
Date: Sat, 26 Sep 2026 10:54:28 +0000
Message-ID: <567025.c5845650009@nixpkgs.nixlore.dev>
In-Reply-To: <567025@nixpkgs.nixlore.dev>
References: <567025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/567025#issuecomment-5845650009
X-GitHub-Login: no-ej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ portfolio
WARNING: Using incubator modules: jdk.incubator.vector
Sep 26, 2026 07:51:46 AM org.apache.aries.spifly.BaseActivator log
INFO: Registered provider com.twelvemonkeys.imageio.plugins.bmp.BMPImageReaderSpi of service javax.imageio.spi.ImageReaderSpi in bundle com.twelvemonkeys.imageio.bmp
Sep 26, 2026 07:51:46 AM org.apache.aries.spifly.BaseActivator log
INFO: Registered provider com.twelvemonkeys.imageio.plugins.bmp.CURImageReaderSpi of service javax.imageio.spi.ImageReaderSpi in bundle com.twelvemonkeys.imageio.bmp
Sep 26, 2026 07:51:46 AM org.apache.aries.spifly.BaseActivator log
INFO: Registered provider com.twelvemonkeys.imageio.plugins.bmp.ICOImageReaderSpi of service javax.imageio.spi.ImageReaderSpi in bundle com.twelvemonkeys.imageio.bmp
Sep 26, 2026 07:51:46 AM org.apache.aries.spifly.BaseActivator log
INFO: Registered provider com.twelvemonkeys.imageio.plugins.bmp.BMPImageWriterSpi of service javax.imageio.spi.ImageWriterSpi in bundle com.twelvemonkeys.imageio.bmp
Sep 26, 2026 07:51:46 AM org.apache.aries.spifly.BaseActivator log
INFO: Registered provider com.twelvemonkeys.imageio.plugins.bmp.ICOImageWriterSpi of service javax.imageio.spi.ImageWriterSpi in bundle com.twelvemonkeys.imageio.bmp

** (Portfolio Performance:119373): CRITICAL **: 07:51:48.258: JNI class pointer is NULL for class org/eclipse/swt/accessibility/AccessibleObject


(Portfolio Performance:119373): Gtk-WARNING **: 07:51:48.708: Negative content width -5 (allocation 13, extents 9x9) while allocating gadget (node entry, owner GtkSearchEntry)
*** BUG ***
In pixman_region32_init_rect: Invalid rectangle passed
Set a breakpoint on '_pixman_log_error' to debug

*** BUG ***
In pixman_region32_init_rect: Invalid rectangle passed
Set a breakpoint on '_pixman_log_error' to debug

SLF4J(W): No SLF4J providers were found.
SLF4J(W): Defaulting to no-operation (NOP) logger implementation
SLF4J(W): See https://www.slf4j.org/codes.html#noProviders for further details.

(Portfolio Performance:119373): Gdk-CRITICAL **: 07:51:53.753: gdk_threads_set_lock_functions: assertion 'gdk_threads_lock == NULL && gdk_threads_unlock == NULL' failed
```
