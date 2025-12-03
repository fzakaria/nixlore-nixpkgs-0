From: "LuckShiba" <LuckShiba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dms-shell, dsearch, dgop, dms-greeter: init packages and NixOS modules
Date: Wed, 03 Dec 2025 21:24:40 +0000
Message-ID: <467407.c3608897547@nixpkgs.nixlore.dev>
In-Reply-To: <467407@nixpkgs.nixlore.dev>
References: <467407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467407#issuecomment-3608897547
X-GitHub-Login: LuckShiba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fails with hash mismatches on both x86 and arm linux when running through nixpkgs-review:
> 
> ```
> error: Cannot build '/nix/store/ad6wcyy84izbmw1dqbaq91jm2llrzjvj-review-shell.drv'.
>        Reason: 2 dependencies failed.
>        Output paths:
>          /nix/store/yysc962nirnd0pyvizxcrdp5jjzlpbll-review-shell
> ┏━ 7 Errors:
>  ⋮
> ┃        Output paths:
> ┃          /nix/store/gc88ibqf01jbc2f6f5lrfyw8v3yhwdxf-dsearch-0.0.7
> ┃ error: Cannot build '/nix/store/hwl48k4ji4039fqfnc9hxddwqvqvsr23-dsearch-0.0.7-go-modules.drv'.
> ┃        Reason: 1 dependency failed.
> ┃        Output paths:
> ┃          /nix/store/bbk74nx94zmq3z688ij4kfamdlsa6561-dsearch-0.0.7-go-modules
> ┃ error: hash mismatch in fixed-output derivation '/nix/store/x714n9rag7gw17524qpm7a19zxxxy061-source.drv':
> ┃          specified: sha256-iyeIqpFn49CwftVeiYHaw2mSfJeZw2gX7urOzwnWQiA=
> ┃             got:    sha256-rtfymtzsxEuto1mOm8A5ubREJzXKCai6dw9Na1Fa21Q=
> ┃ error: Cannot build '/nix/store/856z85wfw6gfd07h1rjqh7i69pmr6k8v-dgop-0.1.11.drv'.
> ┃        Reason: 2 dependencies failed.
> ┃        Output paths:
> ┃          /nix/store/q6ipwcpsr226b5n53clzsrmbrb81kmz5-dgop-0.1.11
> ┃ error: Cannot build '/nix/store/4cdw8fydr0b7ywr4dp2yzj80cv100x2z-dgop-0.1.11-go-modules.drv'.
> ┃        Reason: 1 dependency failed.
> ┃        Output paths:
> ┃          /nix/store/pj24bpsvsygmz82vdsjm8xsyrmj9rxbq-dgop-0.1.11-go-modules
> ┃ error: hash mismatch in fixed-output derivation '/nix/store/p9jq85p86rixrdnj8sw0yvkpcli4id36-source.drv':
> ┃          specified: sha256-UykYGrGFOFTmDpKTLNxj1wvd1gbDG4TkqLNSbV0TYwk=
> ┃             got:    sha256-QhzRn7pYN35IFpKjjxJAj3GPJECuC+VLhoGem3ezycc=
> ┣━ Dependency Graph:
> ```
Hash fixed!
