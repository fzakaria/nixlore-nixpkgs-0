From: "kybe236" <kybe236@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nerd-fonts.m+: Name prevents building
Date: Sat, 11 Apr 2026 13:12:47 +0000
Message-ID: <508908.c4229481001@nixpkgs.nixlore.dev>
In-Reply-To: <508908@nixpkgs.nixlore.dev>
References: <508908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508908#issuecomment-4229481001
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> ### Describe the bug
> 
> The package name contains a `+` symbol. As documented in `nixpkgs` it fails to install.

As a workaround you could use `nix-shell -p nerd-fonts.\"m+\"` i think
