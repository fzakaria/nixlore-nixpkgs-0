From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goaccess: 1.11 -> 1.12
Date: Mon, 21 Sep 2026 20:13:53 +0000
Message-ID: <564786.r5271374296@nixpkgs.nixlore.dev>
In-Reply-To: <564786@nixpkgs.nixlore.dev>
References: <564786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564786#pullrequestreview-5271374296
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
❯ /nix/store/b175d5vfqfm8654kzjvrpilyrdk0p0qj-goaccess-1.12/bin/goaccess --version
GoAccess - 1.12.
For more details visit: https://goaccess.io/
Copyright (C) 2009-2026 by Gerardo Orellana

Build configure arguments:
  --disable-dependency-tracking --prefix=/nix/store/b175d5vfqfm8654kzjvrpilyrdk0p0qj-goaccess-1.12 --enable-utf8 --with-openssl --enable-geoip=mmdb CC=gcc
```

Confirmed that the now embedded build arguments do not bloat the runtime closure.

Reviewed-by: NickCao <NickCao@users.noreply.github.com>
