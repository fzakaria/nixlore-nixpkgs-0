From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: wpsoffice
Date: Sun, 17 Aug 2025 11:35:48 +0000
Message-ID: <433016.c3194327060@nixpkgs.nixlore.dev>
In-Reply-To: <433016@nixpkgs.nixlore.dev>
References: <433016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433016#issuecomment-3194327060
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got a different hash:

```console
error: hash mismatch in fixed-output derivation '/nix/store/60v20gxcfkpm7iyaa123y85al1rs237k-wps-office_11.1.0.11723.XA_amd64.deb.drv':
        likely URL: (unknown)
         specified: sha256-o8njvwE/UsQpPuLyChxGAZ4euvwfuaHxs5pfUvcM7kI=
            got:    sha256-oJ1KxKPly4h1S30ObrbpEZCC2k/ybPozP8GErwwuvBw=
```

Looks like it changes every time...
