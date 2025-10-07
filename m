From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playball: init at 3.2.0
Date: Tue, 07 Oct 2025 07:24:21 +0000
Message-ID: <449374.rc2409653472@nixpkgs.nixlore.dev>
In-Reply-To: <449374.patch.c7aa2bdd7fdf@nixpkgs.nixlore.dev>
References: <449374@nixpkgs.nixlore.dev> <449374.patch.c7aa2bdd7fdf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449374#discussion_r2409653472
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -18354,6 +18354,12 @@
> [...]
>      name = "Nick Novitski";
>    };
> +  nickthegroot = {
> +    name = "Nick DeGroot";
> +    email = "nick@nickthegroot.com";
> +    github = "nickthegroot";
> +    githubId = 1966472;
> +  };

Maintainer entry should be added in a separate commit (within this PR! don't open a new one) that _precedes_ newly added content
