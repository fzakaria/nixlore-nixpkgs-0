From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swpui: init at 0.2.0
Date: Wed, 29 Apr 2026 21:45:30 +0000
Message-ID: <514814.c4347753915@nixpkgs.nixlore.dev>
In-Reply-To: <514814@nixpkgs.nixlore.dev>
References: <514814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514814#issuecomment-4347753915
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Firstly, thanks for submitting this PR!

> Since the package doesn't seem to have a lot of users right now, it might also be good to just provide the package as a flake output instead for now :)

I agree. The project is only ~2mo old and doesn't yet have any GitHub stars or watchers (for whatever that's worth).

As per https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package :

> * Is the package ready for general use?
>   We don't want to include projects that are too immature or are going to be abandoned immediately.
>   In case of doubt, check with upstream.
> * How realistic is it that it will be used by other people?
>   It's good that nixpkgs caters to various niches, but if it's a niche of 5 people it's probably too small.
>   A good estimate is checking upstream issues and pull requests, or other software repositories.
>     * Library packages should have at least one dependent.
>       If possible, that dependent should be packaged in the same PR the library is added in, as a sanity check.
>       If it is not possible to package the dependent, a minimal test program should be added to `passthru.tests`.
> * Is the software actively maintained upstream?
>   Especially packages that are security-critical, rely on fast-moving dependencies, or affect data integrity should see regular maintenance.
> 
> If any of these questions' answer is no, then you should probably not add the package.

_(some points omitted)_

There's no black and white criteria, but I think we'd currently struggle to justify _"how realistic is it that it will be used by other people"_.

For what it's worth, the derivation itself looks reasonable. I'd be happy to revisit and review as/when the project can demonstrate a bigger userbase.
