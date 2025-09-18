From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gophertube: init at 2.8.0
Date: Thu, 18 Sep 2025 16:58:26 +0000
Message-ID: <433755.rc2360312516@nixpkgs.nixlore.dev>
In-Reply-To: <433755.patch.dc2c7d848133@nixpkgs.nixlore.dev>
References: <433755@nixpkgs.nixlore.dev> <433755.patch.dc2c7d848133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433755#discussion_r2360312516
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -23990,6 +23990,12 @@
> [...]
>      keys = [ { fingerprint = "A6B6 D031 782E BDF7 631A  8E7E A874 DB2C BFD3 CFD0"; } ];
>    };
> +  spreetin = {
> +    email = "spreetin@protonmail.com";
> +    name = "David Falk";
> +    github = "spreetin";
> +    githubId = 7392173;
> +  };

Validated that `gh api /user/7392173` matches the details here!
