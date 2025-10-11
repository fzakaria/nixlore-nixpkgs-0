From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich: add secretSettings option
Date: Sat, 11 Oct 2025 19:07:40 +0000
Message-ID: <448238.c3393597467@nixpkgs.nixlore.dev>
In-Reply-To: <448238@nixpkgs.nixlore.dev>
References: <448238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448238#issuecomment-3393597467
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you see a way to change that? It shouldn't be too hard to make
> 
> https://github.com/NixOS/nixpkgs/blob/ed79f4bf13c5784b71ff07aad8357ffee9a16f32/nixos/lib/utils.nix#L362
> 
> use `$CREDENTIALS_DIRECTORY`.

Yeah should definitely be possible! Probably needs some shenanigans to map option paths to credential identifiers (remove any colons, or possibly other special chars). I'll see if I can cook something up

EDIT: See https://github.com/NixOS/nixpkgs/pull/453185
