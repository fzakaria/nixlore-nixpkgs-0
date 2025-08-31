From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pynitrokey
Date: Sun, 31 Aug 2025 06:05:56 +0000
Message-ID: <438287.c3239806433@nixpkgs.nixlore.dev>
In-Reply-To: <438287@nixpkgs.nixlore.dev>
References: <438287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438287#issuecomment-3239806433
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt, nixos-unstable is supposed to be a rolling release the fact that celery doesn't work because their code is outdated shouldn't hurt the rest of the ecosystem.

This is from the nixos manual for reference:
> The unstable channel, [nixos-unstable](https://channels.nixos.org/nixos-unstable). This corresponds to NixOS’s main development branch, and may thus see radical changes between channel updates. It’s not recommended for production systems.

Celery is for production.

I don't use celery, whoever is using celery on NixOS should have an overlay to use an older version of click till it is fixed. It shouldn't be the other way around, as it is for us on pynitrokey.
