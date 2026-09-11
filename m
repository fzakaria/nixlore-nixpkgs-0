From: "tlvince" <tlvince@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepseek-harness: init at 0.1.6-alpha.1
Date: Fri, 11 Sep 2026 19:22:56 +0000
Message-ID: <554081.c5639553391@nixpkgs.nixlore.dev>
In-Reply-To: <554081@nixpkgs.nixlore.dev>
References: <554081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554081#issuecomment-5639553391
X-GitHub-Login: tlvince
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing [the following](https://github.com/tlvince/nixos-config/actions/runs/34631149359/job/103368008682?pr=526#step:8:1511) on aarch64-linux:

```
error: hash mismatch in fixed-output derivation '/nix/store/zmkhx8mrqhzhgihfxl2mdfdhd2kyn286-deepseek-harness-pnpm-deps.drv':
         specified: sha256-9/sSWKnsgS9Owl+TDTqzz+VjFlYo3hOWhaDJ4ReYUMA=
            got:    sha256-/VnxXqJ3MUXIPB4rXOKu5FtArYVjyEry4ptRNHxYnrc=
```
