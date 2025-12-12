From: "whentze" <whentze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linphonePackages.linphone-desktop: build failure on linux-x86_64
Date: Fri, 12 Dec 2025 12:23:22 +0000
Message-ID: <470112.c3646274957@nixpkgs.nixlore.dev>
In-Reply-To: <470112@nixpkgs.nixlore.dev>
References: <470112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/470112#issuecomment-3646274957
X-GitHub-Login: whentze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a simpler repro, no NixOS needed:

Within a nixpkgs 25.11 checkout, do:
```
nix-build -A linphonePackages.bcunit
```

It's also failing on hydra: https://hydra.nixos.org/build/316092461
