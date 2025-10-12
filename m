From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: opencode
Date: Sun, 12 Oct 2025 04:43:48 +0000
Message-ID: <451228.c3393919748@nixpkgs.nixlore.dev>
In-Reply-To: <451228@nixpkgs.nixlore.dev>
References: <451228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451228#issuecomment-3393919748
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MisileLab
I'm getting a different hash mismatch:
```
error: hash mismatch in fixed-output derivation '/nix/store/fgypqnyj46zhazy011kayfgl27bi84wf-opencode-node_modules-0.14.7.drv':
         specified: sha256-j6p52NXqKsOiySJO83r3qUvxLs1yt8dPG8q5ClOPLA8=
            got:    sha256-iraLejCIkRpvxO5BNcqIsZh7qK9prQkDs66KANZdHng=
```

Edit: the hash changes everytime:
```
error: hash mismatch in fixed-output derivation '/nix/store/fgypqnyj46zhazy011kayfgl27bi84wf-opencode-node_modules-0.14.7.drv':
         specified: sha256-j6p52NXqKsOiySJO83r3qUvxLs1yt8dPG8q5ClOPLA8=
            got:    sha256-shoFG2S2BdoNDgZ7NTjNH42rK3Q2QYwftvTXwqni2IM=
```
