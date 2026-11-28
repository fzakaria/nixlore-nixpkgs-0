From: "FrdrCkII" <FrdrCkII@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sjmcl: init at 1.5.0
Date: Sat, 28 Nov 2026 15:26:46 +0000
Message-ID: <594593.c7241472196@nixpkgs.nixlore.dev>
In-Reply-To: <594593@nixpkgs.nixlore.dev>
References: <594593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594593#issuecomment-7241472196
X-GitHub-Login: FrdrCkII
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR is a continuation of these two PRs:
  - https://github.com/NixOS/nixpkgs/pull/522416 (My early rough implementation)
  - https://github.com/NixOS/nixpkgs/pull/522416 (From @mx6436, much better than mine. Thanks to him for the great work)

https://github.com/NixOS/nixpkgs/pull/522416#issuecomment-6294227453
> This was closed because I no longer maintain this package.
>
> FYI:
>
>     * They have migrated to pnpm
>
>     * curseforge integration will fail without a curseforge API key at build time

This PR fixes these two issues.
  - moving to pnpm
  - using `SJMCL_CURSEFORGE_API_KEY` environment variable to override the curseforge api key
    https://github.com/UNIkeEN/SJMCL/pull/1492

@mx6436 @kilyanni @Hythera @Moraxyc Are you still interested in this package?

details
After I contributed that PR to sjmcl, because of a stupid mistake of my own, I completely lost all my git repositories. So I had to spend a long time rebuilding my NixOS configuration and didn't get a chance to put this explanation in the old PR. I only recently found the time to get back to this PR.
