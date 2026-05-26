From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprmoncfg: init at 1.7.0
Date: Tue, 26 May 2026 18:17:08 +0000
Message-ID: <524473.rc3305928929@nixpkgs.nixlore.dev>
In-Reply-To: <524473.patch.267a21ba0d33@nixpkgs.nixlore.dev>
References: <524473@nixpkgs.nixlore.dev> <524473.patch.267a21ba0d33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524473#discussion_r3305928929
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -5693,6 +5693,12 @@
> [...]
>      github = "criyle";
>    };
> +  crmne = {
> +    email = "carmine@paolino.me";
> +    github = "crmne";
> +    githubId = 106617;
> +    name = "Carmine Paolino";
> +  };

This should be its own commit: `maintainers: add crmne`
