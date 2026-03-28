From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] .github: drop `x86_64-darwin`
Date: Sat, 28 Mar 2026 17:46:19 +0000
Message-ID: <492160.rc3005100659@nixpkgs.nixlore.dev>
In-Reply-To: <492160.rc2955718225@nixpkgs.nixlore.dev>
References: <492160@nixpkgs.nixlore.dev> <492160.rc2955718225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492160#discussion_r3005100659
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
> @@ -13,7 +13,6 @@ For new packages please briefly describe the package or provide a link to its ho
>  - Built on platform:
>    - [ ] x86_64-linux
>    - [ ] aarch64-linux
> -  - [ ] x86_64-darwin

I’m not sure. We *will* continue to support it for the entirety of the 26.05 release cycle on the stable branch, which will continue for half a year after this PR is merged. Ideally, we’d have a different checklist per branch, but that’s not really possible. My feeling is that merging this when we actually drop support from unstable is the right timing, especially as that’s around the time that the pinned development shell tooling will stop working on `x86_64-darwin` too.
