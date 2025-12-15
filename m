From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/github-teams.json: Automated sync
Date: Mon, 15 Dec 2025 22:02:55 +0000
Message-ID: <471116.rc2621010982@nixpkgs.nixlore.dev>
In-Reply-To: <471116.patch.b76f8b44bced@nixpkgs.nixlore.dev>
References: <471116@nixpkgs.nixlore.dev> <471116.patch.b76f8b44bced@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471116#discussion_r2621010982
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/github-teams.json b/maintainers/github-teams.json
> @@ -60,6 +61,7 @@
>        "happysalada": 5317234
>      },
>      "members": {
> +      "Br1ght0ne": 12615679,



@Br1ght0ne Please add yourself to [maintainer-list.nix](https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix), otherwise we can't sync `lib.teams` with the GitHub teams:

```
       error: lib.teams: No maintainer entry for GitHub user @Br1ght0ne who's part of the @NixOS/beam team
```
