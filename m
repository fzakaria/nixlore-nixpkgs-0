From: "keegancsmith" <keegancsmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amp-cli: switch to binaries from npm
Date: Mon, 18 May 2026 08:46:39 +0000
Message-ID: <521496.c4475938948@nixpkgs.nixlore.dev>
In-Reply-To: <521496@nixpkgs.nixlore.dev>
References: <521496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521496#issuecomment-4475938948
X-GitHub-Login: keegancsmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't know enough about how things should work on darwin, is this alright?

```
❯ otool -L /nix/store/rybdql8zsigqw1cxj55627napzz26bqp-amp-cli-0.0.1779083535-g196e66/libexec/amp-cli/amp
/nix/store/rybdql8zsigqw1cxj55627napzz26bqp-amp-cli-0.0.1779083535-g196e66/libexec/amp-cli/amp:
	/usr/lib/libicucore.A.dylib (compatibility version 1.0.0, current version 74.2.0)
	/usr/lib/libresolv.9.dylib (compatibility version 1.0.0, current version 1.0.0)
	/usr/lib/libc++.1.dylib (compatibility version 1.0.0, current version 1800.105.0)
	/usr/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1351.0.0)
```
