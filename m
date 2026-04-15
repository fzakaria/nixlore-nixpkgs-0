From: "sadorowo" <sadorowo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wordpress: add finalPackage attribute
Date: Wed, 15 Apr 2026 09:40:50 +0000
Message-ID: <480739.c4250962296@nixpkgs.nixlore.dev>
In-Reply-To: <480739@nixpkgs.nixlore.dev>
References: <480739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480739#issuecomment-4250962296
X-GitHub-Login: sadorowo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > @sadorowo can you tell me how outside integrations can use this? looks very interesting
> > 
> > 
> > we can copy bundled plugin and theme derivations, by integrations I meant user configurations, my mistake. My primary use case are mutable WordPress instalations.
> 
> do you have a example snippet? i think i need this too ^^

[Yeah](https://git.sador.me/sadorowo/nixos/src/branch/main/hosts/thor/services/staging/parafiaborzeta/mutable.nix), but relevant code is commented, I'll uncomment this on 26.05 release (since this PR probably won't be backported to 25.11)

Edit: so it should appear in nixos-unstable earlier - good for me
