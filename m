From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mole-cleaner: init at 1.31.0
Date: Sat, 21 Mar 2026 21:31:55 +0000
Message-ID: <502042.rc2970301523@nixpkgs.nixlore.dev>
In-Reply-To: <502042.patch.46ba397fff97@nixpkgs.nixlore.dev>
References: <502042@nixpkgs.nixlore.dev> <502042.patch.46ba397fff97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502042#discussion_r2970301523
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -11090,6 +11090,11 @@
>      githubId = 30196;
>      name = "Ian Liu Rodrigues";
>    };
> +  IanHollow = {
> +    github = "IanHollow";
> +    githubId = 72767437;
> +    name = "Ian Holloway";
> +  };

The maintainer list must stay alphabetically sorted (per the file header). This new `IanHollow` entry is currently located after `ianliu`, but case-insensitive sorting would place it earlier (between `iand675` and `ianliu`). Please move it to the correct position to keep the list sorted (to avoid keep-sorted/CI failures).
