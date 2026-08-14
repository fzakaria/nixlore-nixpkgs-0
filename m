From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nuke-references: replace perl with sed, add tests and documentation
Date: Fri, 14 Aug 2026 08:49:58 +0000
Message-ID: <549486.rc3782349297@nixpkgs.nixlore.dev>
In-Reply-To: <549486.patch.e6356e1c28f6@nixpkgs.nixlore.dev>
References: <549486@nixpkgs.nixlore.dev> <549486.patch.e6356e1c28f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549486#discussion_r3782349297
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/packages/build-support.md b/doc/packages/build-support.md
> @@ -103,3 +103,45 @@ replaceVarsWith {
> [...]
> +`nuke-refs` can be used to scrub such unwanted references.
> +
> +`nuke-refs [-e <path>]... file...` scrubs every store path reference in each `file` in place.
> +One or more `-e path` arguments may be given to keep specific store paths from being replaced.
> +
> +::: {.note}
> +Despite `-e` consuming an entire path to a nix store realisation (i.e. `-e /nix/store/<hash>-foo`), `nuke-refs` will only match the hash portion of the path.
> +So if you were to pass `-e /nix/store/<hash>-foo`, `nuke-refs` would also exclude `/nix/store/<hash>-bar` given the `<hash>` is the same.

Not sure what this means? 
Say this more direct and avoid hedging (would also exclude -> excludes, so if you were to pass -> If you pass)
What does "exclude" mean here?
