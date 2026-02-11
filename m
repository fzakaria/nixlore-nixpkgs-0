From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] generate-answer-file: init at 2.2
Date: Wed, 11 Feb 2026 14:34:06 +0000
Message-ID: <489390.rc2793637161@nixpkgs.nixlore.dev>
In-Reply-To: <489390.patch.e541d260890a@nixpkgs.nixlore.dev>
References: <489390@nixpkgs.nixlore.dev> <489390.patch.e541d260890a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489390#discussion_r2793637161
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -4203,6 +4211,12 @@
> [...]
>      name = "Caique";
>    };
> +  Cairnstew = {
> +    email = "sean.cairnsst@gmail.com";
> +    github = "Cairnstew";
> +    githubId = 15699393;
> +    name = "Sean Cairns";
> +  };

This needs to be in a separate commit `maintainers: add Cairnstew`, preceding `generate-answer-file: init at 2.2`
