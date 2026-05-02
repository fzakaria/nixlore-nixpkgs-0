From: "S0AndS0" <S0AndS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prettier: 3.6.2 -> 3.8.1
Date: Sat, 02 May 2026 16:14:59 +0000
Message-ID: <511482.c4364218281@nixpkgs.nixlore.dev>
In-Reply-To: <511482@nixpkgs.nixlore.dev>
References: <511482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511482#issuecomment-4364218281
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Some guidance on how to resolve this would be much appreciated as "it builds on my device" be `true`, and no amount of web-searching on my end has so far exposed how to make `builtins.fetchTarball` happy here
> 
> you might have https://nix.dev/manual/nix/2.28/command-ref/conf-file#conf-restrict-eval enabled for some reason 🤷‍♂️

Errors be when CI/CD pipelines try to do their thing, I.E. builds fine on my machine, so feels weird to me for Prettier to require messing with `config.allowed-uris`
