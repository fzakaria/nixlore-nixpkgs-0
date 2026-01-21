From: "camelpunch" <camelpunch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwig-studio: fixes the onset detection when started from the desktop
Date: Wed, 21 Jan 2026 13:09:20 +0000
Message-ID: <482022.c3778061670@nixpkgs.nixlore.dev>
In-Reply-To: <482022@nixpkgs.nixlore.dev>
References: <482022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482022#issuecomment-3778061670
X-GitHub-Login: camelpunch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seeing output like this in the logs. Don't know if it's related:

```
ramona-server error] Connection broken with client:
        java.net.SocketException: Socket closed
        at java.base/sun.nio.ch.NioSocketImpl.endRead(Unknown Source)
        at java.base/sun.nio.ch.NioSocketImpl.implRead(Unknown Source)
        at java.base/sun.nio.ch.NioSocketImpl.read(Unknown Source)
        at java.base/sun.nio.ch.NioSocketImpl$1.read(Unknown Source)
        at java.base/java.net.Socket$SocketInputStream.read(Unknown Source)
        at java.base/java.io.BufferedInputStream.fill(Unknown Source)
        at java.base/java.io.BufferedInputStream.read1(Unknown Source)
        at java.base/java.io.BufferedInputStream.implRead(Unknown Source)
        at java.base/java.io.BufferedInputStream.read(Unknown Source)
        at com.bitwig.ramona.serial.AGq.GC2(SourceFile:259)
        at com.bitwig.ramona.serial.AGq.onT(SourceFile:413)
        at cgp.OSp(SourceFile:777)
        at cgp.Ivg(SourceFile:599)
        at cgp.Ivg(SourceFile:580)
        at com.bitwig.ramona.protocol.rAn.Ivg(SourceFile:88)
        at chm.kyS(SourceFile:393)
        at chn.run(SourceFile:277)
```
