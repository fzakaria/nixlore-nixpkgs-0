From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.gephipy: init at 0.0.2
Date: Sat, 21 Mar 2026 06:53:15 +0000
Message-ID: <501711.rc2969238985@nixpkgs.nixlore.dev>
In-Reply-To: <501711.patch.ba6acc9292b9@nixpkgs.nixlore.dev>
References: <501711@nixpkgs.nixlore.dev> <501711.patch.ba6acc9292b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501711#discussion_r2969238985
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -6461,6 +6408,11 @@
>      githubId = 8864716;
>      name = "Duarte David";
>    };
> +  demic-dev = {
> +    name = "Michele De Cillis";
> +    github = "demic-dev";
> +    githubId = 59309595;
> +  };

Maintainer entry must _precede_ newly added content, otherwise it (your package) won't evaluate
