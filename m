From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] spice-gtk: 0.42 -> 0.43; split into spice-glib and spice-gtk
Date: Wed, 26 Aug 2026 08:04:31 +0000
Message-ID: <550821.c5422394739@nixpkgs.nixlore.dev>
In-Reply-To: <550821@nixpkgs.nixlore.dev>
References: <550821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550821#issuecomment-5422394739
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's the same error I had above:

```
2026-08-26T00:09:42.4954900Z python3.14-libvirt-python> Running phase: pythonRemoveBinBytecodePhase
2026-08-26T00:09:42.5096590Z python3.14-libvirt-python> Running phase: pythonImportsCheckPhase
2026-08-26T00:09:42.5287640Z python3.14-libvirt-python> Executing pythonImportsCheckPhase
2026-08-26T00:09:42.5397100Z python3.14-libvirt-python> Check whether the following modules can be imported: libvirt
2026-08-26T00:09:43.1528140Z python3.14-libvirt-python> Auto configuration failed
2026-08-26T00:09:43.1635440Z python3.14-libvirt-python> 8316493184:error:02FFF001:system library:func(4095):Operation not permitted:/AppleInternal/Library/BuildRoots/4~CNqEugB7-7yoTeHDwKLZ0PRIsI79y9XP33qXeIo/Library/Caches/com.apple.xbs/TemporaryDirectory.MoIAiI/Sources/libressl/libressl-3.3/crypto/bio/bss_file.c:122:fopen('/private/etc/ssl/openssl.cnf', 'rb')
2026-08-26T00:09:43.1738090Z python3.14-libvirt-python> 8316493184:error:20FFF002:BIO routines:CRYPTO_internal:system lib:/AppleInternal/Library/BuildRoots/4~CNqEugB7-7yoTeHDwKLZ0PRIsI79y9XP33qXeIo/Library/Caches/com.apple.xbs/TemporaryDirectory.MoIAiI/Sources/libressl/libressl-3.3/crypto/bio/bss_file.c:127:
2026-08-26T00:09:43.1847180Z python3.14-libvirt-python> 8316493184:error:0EFFF002:configuration file routines:CRYPTO_internal:system lib:/AppleInternal/Library/BuildRoots/4~CNqEugB7-7yoTeHDwKLZ0PRIsI79y9XP33qXeIo/Library/Caches/com.apple.xbs/TemporaryDirectory.MoIAiI/Sources/libressl/libressl-3.3/crypto/conf/conf_def.c:202:
2026-08-26T00:09:43.1925470Z error: Cannot build '/nix/store/d00lh6awlvansnzkisf2riiqq0a803l3-python3.14-libvirt-python-12.6.0.drv'.
2026-08-26T00:09:43.2029970Z        Reason: builder failed with exit code 1.
2026-08-26T00:09:43.2134930Z        Output paths:
2026-08-26T00:09:43.2236720Z          /nix/store/19grbya8pv20xicwzr2p841n1hn4bv85-python3.14-libvirt-python-12.6.0
2026-08-26T00:09:43.2339970Z          /nix/store/r7nqwcj8j8f11clyp3gyc6jchas1mcpk-python3.14-libvirt-python-12.6.0-dist
```
