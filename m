From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/snmptrapd: init
Date: Fri, 19 Dec 2025 05:47:32 +0000
Message-ID: <472280.rc2633711305@nixpkgs.nixlore.dev>
In-Reply-To: <472280.patch.d55d79c8264b@nixpkgs.nixlore.dev>
References: <472280@nixpkgs.nixlore.dev> <472280.patch.d55d79c8264b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472280#discussion_r2633711305
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -13445,6 +13445,13 @@
>      email = "nixos@karpfen.dev";
>      matrix = "@karpfen:matrix.org";
>    };
> +  kashu-02 = {
> +    email = "kashu@kashu.dev";
> +    github = "kashu-02 ";

There is a trailing space after the GitHub username. The github field should be "kashu-02" without the trailing space.
```suggestion
    github = "kashu-02";
```
