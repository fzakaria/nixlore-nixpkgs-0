From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: document desktopToDarwinBundle hook
Date: Sun, 24 May 2026 10:29:41 +0000
Message-ID: <522725.r4352171531@nixpkgs.nixlore.dev>
In-Reply-To: <522725@nixpkgs.nixlore.dev>
References: <522725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522725#pullrequestreview-4352171531
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Approving: structure and grammar wise this looks good.

Also note that https://github.com/nixos/nixpkgs/issues/120998 is still open.
Meaning a lot of people will not understand "how to use a setup hook"

I would add a clarifying comment:

```nix
  nativeBuildInputs = [
    # See: copyDesktopItems hook
    copyDesktopItems 
    # Register the desktopToDarwinBundle hooks
    desktopToDarwinBundle
  ];
``` 

It seems: copyDesktopItems hook is not documented though. :) So maybe leave that comment out for now.

only open question: why does this require `__structuredAttrs` ?

Reviewed-by: hsjobeki <hsjobeki@users.noreply.github.com>
