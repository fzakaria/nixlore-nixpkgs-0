From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] .github: drop `x86_64-darwin`
Date: Mon, 22 Jun 2026 21:02:20 +0000
Message-ID: <492160.rc3455424495@nixpkgs.nixlore.dev>
In-Reply-To: <492160.rc2955718225@nixpkgs.nixlore.dev>
References: <492160@nixpkgs.nixlore.dev> <492160.rc2955718225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492160#discussion_r3455424495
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

> We _will_ continue to support it for the entirety of the 26.05 release cycle on the stable branch, which will continue for half a year after this PR is merged. Ideally, we’d have a different checklist per branch, but that’s not really possible. My feeling is that merging this when we actually drop support from unstable is the right timing, especially as that’s around the time that the pinned development shell tooling will stop working on `x86_64-darwin` too.

I'm also a bit frustrated that we can't drop the checklist item on master and keep it on release-26.05. But I think your position is reasonable.
