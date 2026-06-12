From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] run0-sudo-shim: init at 1.3.1
Date: Fri, 12 Jun 2026 14:55:18 +0000
Message-ID: <531037.c4692407935@nixpkgs.nixlore.dev>
In-Reply-To: <531037@nixpkgs.nixlore.dev>
References: <531037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531037#issuecomment-4692407935
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > may also want `passthru.updateScript = nix-update-script { };` and `meta.changelog = "https://github.com/LordGrimmauld/run0-sudo-shim/releases/tag/${finalAttrs.version}";`, up to you
> 
> The nix update script is unnecesarry unless you want to pass extra params to it.

for r-ryantm, maybe (it seems iffy, and i think part of it is that it falls back to repology), but it's nice for manually invoking `maintainers/scripts/update.nix` locally and such.
