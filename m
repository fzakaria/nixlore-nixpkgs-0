From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.teams: Sync from GitHub (members/shortName/scope)
Date: Tue, 21 Oct 2025 19:59:53 +0000
Message-ID: <450864.rc2449561854@nixpkgs.nixlore.dev>
In-Reply-To: <450864.rc2449156674@nixpkgs.nixlore.dev>
References: <450864@nixpkgs.nixlore.dev> <450864.rc2449156674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450864#discussion_r2449561854
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
> @@ -569,6 +572,7 @@ with lib.maintainers;
>        maralorn
>        sternenseemann
>        wolfgangwalther
> +      peti

I'd rather not make assumptions, we can ask directly: @NixOS/haskell and @peti, do you want to keep @peti as part of the Haskell team? After this PR, this means that peti would also be in `lib.teams.haskell` and be therefore requested for that teams package updates (though that's soon configurable[^1]). Alternatively, removing peti means he'll lose access to the Haskell repos. Of course you can also create a separate team to have better separation of concerns.

[^1]: Once https://github.com/NixOS/nixpkgs/issues/447514 is done (which I'll work on after this PR), it's also possible for team maintainers to configure certain team members to not get requested for review.
