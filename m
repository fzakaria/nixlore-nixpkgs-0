From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] team/nim: init
Date: Wed, 12 Nov 2025 13:21:15 +0000
Message-ID: <460881.rc2518289528@nixpkgs.nixlore.dev>
In-Reply-To: <460881.patch.95e1e45298fa@nixpkgs.nixlore.dev>
References: <460881@nixpkgs.nixlore.dev> <460881.patch.95e1e45298fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460881#discussion_r2518289528
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
> @@ -706,6 +706,16 @@ with lib.maintainers;
> [...]
>    };
>  
> +  nim = {
> +    members = [
> +      eveeifyeve
> +      daylinmorgan
> +    ];
> +    scope = "Maintains the nim lanaugage and build tooling.";

```suggestion
    scope = "Maintains the nim language and build tooling.";
```
