From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] helium: init at 0.4.6.1
Date: Sat, 20 Sep 2025 10:08:28 +0000
Message-ID: <444577.rc2365566886@nixpkgs.nixlore.dev>
In-Reply-To: <444577.patch.4c9a64c42526@nixpkgs.nixlore.dev>
References: <444577@nixpkgs.nixlore.dev> <444577.patch.4c9a64c42526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444577#discussion_r2365566886
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -14225,6 +14225,12 @@
> [...]
>      name = "Gwendolyn Quasebarth";
>    };
> +  lalit64 = {
> +    email = "lalit.yalamanchili@gmail.com";
> +    github = "lalit64";
> +    githubId = 79628080;
> +    name = "Lalit Yalamanchili";
> +  };

maintainer entry should be added in a separate _commit_ (within this PR! don't open a new one) that _precedes_ the new content
