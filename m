From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teams/redox: init
Date: Tue, 30 Dec 2025 05:52:56 +0000
Message-ID: <475235.rc2652279808@nixpkgs.nixlore.dev>
In-Reply-To: <475235.patch.7cb0c8ba58c1@nixpkgs.nixlore.dev>
References: <475235@nixpkgs.nixlore.dev> <475235.patch.7cb0c8ba58c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475235#discussion_r2652279808
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
> @@ -868,6 +868,10 @@ with lib.maintainers;
>      shortName = "Red Code Labs";
>    };
>  
> +  redox = {
> +    github = "redox-core";
> +  };

```suggestion
  redox = {
    members = [
      theoparis
      eveeifyeve
      ericson2314
    ];
    scope = "Maintains the redox package set";
    shortName = "Redox";
  };
```
