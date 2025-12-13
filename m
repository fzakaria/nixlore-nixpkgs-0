From: "M0NsTeRRR" <M0NsTeRRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.tombi-toml.tombi: init at 0.7.7
Date: Sat, 13 Dec 2025 03:52:13 +0000
Message-ID: <470188.c3648881349@nixpkgs.nixlore.dev>
In-Reply-To: <470188@nixpkgs.nixlore.dev>
References: <470188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470188#issuecomment-3648881349
X-GitHub-Login: M0NsTeRRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You may also want to check on this:
>
> ```
> error: hash mismatch in fixed-output derivation '/nix/store/nfhw5ff0c82rwn1csbxx6wxy0n24b58j-tombi-toml-tombi.zip.drv':
>          specified: sha256-biWq6nsO4XGOMSUA9/yXMejC1wTDKsuQdPU26w0r4Lg=
>             got:    sha256-I1I41dKvxQpAGgB5RICwHUunLBC35tLRCx9p/QR4qyg=
> ```
Hey thanks for your review, I'm still new when contributing to nixos. I've tried nixpkgs-review and got :
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 470188`
Commit: `66c1f788254b2002f9ef1a9c74c454ca14ba9a2c`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- nixpkgs-manual
- vscode-extensions.tombi-toml.tombi

> tbh this could (should?) probalby be inlined in the file, but I think this is fine how it is too

I just did the same as with some other files, I don’t really have an opinion on it.
