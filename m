From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.teams: Sync from GitHub (members/shortName/scope)
Date: Tue, 21 Oct 2025 17:33:18 +0000
Message-ID: <450864.rc2449156674@nixpkgs.nixlore.dev>
In-Reply-To: <450864.patch.7636389851e3@nixpkgs.nixlore.dev>
References: <450864@nixpkgs.nixlore.dev> <450864.patch.7636389851e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450864#discussion_r2449156674
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
> @@ -569,6 +572,7 @@ with lib.maintainers;
>        maralorn
>        sternenseemann
>        wolfgangwalther
> +      peti

Pretty sure peti was removed from the team on purpose. I don't think adding him would be in his interest, because that involves a lot of notifications.

I last asked about this here: https://github.com/NixOS/nixpkgs/pull/354409#discussion_r2188192960

"honorary member" reads to me as: Let's remove him from the GitHub team. He doesn't maintain these other repos anyway - and if he ever needs access, it will be easy enough to give it to him.
