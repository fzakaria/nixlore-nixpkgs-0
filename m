From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.osenv: init at 1.1.2
Date: Thu, 21 May 2026 10:46:22 +0000
Message-ID: <522382.c4507354086@nixpkgs.nixlore.dev>
In-Reply-To: <522382@nixpkgs.nixlore.dev>
References: <522382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522382#issuecomment-4507354086
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/b34d83610cfd10ef6b2fa97b77f5b0f91143ceb8/pkgs/README.md#quick-start-to-adding-a-package

> Before adding a new package, please consider the following questions:
>
> [...]
> - How realistic is it that it will be used by other people? It's good that nixpkgs caters to various niches, but if it's a niche of 5 people it's probably too small. A good estimate is checking upstream issues and pull requests, or other software repositories.
>
>    - Library packages should have at least one dependent. If possible, that dependent should be packaged in the same PR the library is added in, as a sanity check. If it is not possible to package the dependent, a minimal test program should be added to passthru.tests.
>
> [...]
>
> If any of these questions' answer is no, then you should probably not add the package. 

As this package is fairly new, and doesn't have any dependents in nixpkgs yet, it's probably too soon to add it here.
