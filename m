From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] .github: drop `x86_64-darwin`
Date: Sat, 28 Mar 2026 17:49:42 +0000
Message-ID: <492160.rc3005105601@nixpkgs.nixlore.dev>
In-Reply-To: <492160.rc2955718225@nixpkgs.nixlore.dev>
References: <492160@nixpkgs.nixlore.dev> <492160.rc2955718225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492160#discussion_r3005105601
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

FWIW, I’d say that if we were going to drop it from the PR template before 26.11, we could drop it from `.github/workflows/build.yml` too – which is after all essentially an automated version of a checkbox like this for development shell changes. https://github.com/NixOS/nixpkgs/pull/493096 and https://github.com/NixOS/nixpkgs/pull/492189 are the things that definitely need to wait for 26.11 because they’d impact users.
