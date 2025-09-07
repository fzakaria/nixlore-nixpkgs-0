From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: add uutils-coreutils stdenv (rebased)
Date: Sun, 07 Sep 2025 09:25:16 +0000
Message-ID: <439351.c3263617277@nixpkgs.nixlore.dev>
In-Reply-To: <439351@nixpkgs.nixlore.dev>
References: <439351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439351#issuecomment-3263617277
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it is right now
```
$ nix why-depends --derivation .#pkgsUutils.hello .#uutils-coreutils | cat
/nix/store/v6scbdasqafp20csvsaba61vzg3kxcjq-hello-2.12.2.drv
└───/nix/store/23p153wlf7qklqxvjvfn0ca13qmcia15-stdenv-linux.drv
    └───/nix/store/a49znx19kn56fnx303b6mxjrv7ac4fx2-uutils-coreutils-0.2.0.drv
```
