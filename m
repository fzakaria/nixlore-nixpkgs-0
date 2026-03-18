From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] .github: drop `x86_64-darwin`
Date: Wed, 18 Mar 2026 19:22:27 +0000
Message-ID: <492160.rc2955718225@nixpkgs.nixlore.dev>
In-Reply-To: <492160.patch.6657df3e12f8@nixpkgs.nixlore.dev>
References: <492160@nixpkgs.nixlore.dev> <492160.patch.6657df3e12f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492160#discussion_r2955718225
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
> @@ -13,7 +13,6 @@ For new packages please briefly describe the package or provide a link to its ho
>  - Built on platform:
>    - [ ] x86_64-linux
>    - [ ] aarch64-linux
> -  - [ ] x86_64-darwin

Could we extract this to another PR to merge it early (i.e. now)?
Dropping the PR template entry feels like a nice early hint to contributors that `x86_64-darwin` is deprecated.

On the other hand, you could argue it is still "supported" until it is actually removed, so we should continue testing against it.
