From: "fmbearmf" <fmbearmf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dwm
Date: Mon, 15 Sep 2025 04:57:32 +0000
Message-ID: <442855.c3290491518@nixpkgs.nixlore.dev>
In-Reply-To: <442855@nixpkgs.nixlore.dev>
References: <442855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442855#issuecomment-3290491518
X-GitHub-Login: fmbearmf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-build -A dwm
these 15 paths will be fetched (2.82 MiB download, 9.95 MiB unpacked):
  /nix/store/scirrfdcp47bhxaaw6n5q9gwlzxd8hcr-brotli-1.1.0-lib
  /nix/store/k9q0wrnif5m9fxvk1rxbz777blpxkqg5-dejavu-fonts-minimal-2.37
  /nix/store/qf8awsq5yqldw27i6jnkgd6q49gqxgb4-dwm-6.6
  /nix/store/lscizzvxksjpvqd0kjkd04q264qq22yr-fontconfig-2.16.2
  /nix/store/kld68jc4zmliifsvhq8gwrn85zxr8vr4-fontconfig-2.16.2-lib
  /nix/store/95gvjj2dq0fn7x95zppnkpbril4djmnn-freetype-2.13.3
  /nix/store/rvx9p4dhgbf9ch5lvwfk8pk01zfm6ih2-libXft-2.3.9
  /nix/store/xczzyjgbid5krg4wqmgk0zfvdinilwkw-libXinerama-1.1.5
  /nix/store/acdymp33g8mgllql8s80li89fafakjam-libpng-apng-1.6.49
  /nix/store/wfna2fx4023769504rjzgn0mz0m6bc0c-libx11-1.8.12
  /nix/store/z33vk6wn8gjndbjx5szwadxckchh3p70-libxau-1.0.12
  /nix/store/3q0df4j93xpcdv69mm8b4ll6rfawkmaf-**libxcb**-1.17.0
  /nix/store/gqy115r3rfasx1i1vq9pvnjyq75q31j9-libxdmcp-1.1.5
  /nix/store/vqviqi56cf6wri18bscgxgx45lwb6mgc-libxext-1.3.6
  /nix/store/z91n482d5j83vwahjbp7ynrsz2hka8js-libxrender-0.9.12
```

interestingly it seems to be pulling in libxcb already, at least on [my local copy](https://github.com/NixOS/nixpkgs/commit/027817845f385748e340db8ce56ccaab00b47f92)
