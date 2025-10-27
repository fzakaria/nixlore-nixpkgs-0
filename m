From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Packaged SGLauncher and SGNotes from SGDE project(second try reforking the repo)
Date: Mon, 27 Oct 2025 15:20:36 +0000
Message-ID: <456028.rc2466090872@nixpkgs.nixlore.dev>
In-Reply-To: <456028.patch.48571c9dc126@nixpkgs.nixlore.dev>
References: <456028@nixpkgs.nixlore.dev> <456028.patch.48571c9dc126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456028#discussion_r2466090872
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -29216,5 +29216,11 @@
> [...]
>      name = "Mathias Zhang";
>    };
> +  reylak = {
> +    name = "El Reylak";
> +    email = "ANGULO18112008@gmail.com";
> +    github = "Reylak-dev";
> +    githubId = 178049808;
> +  };

this is what CI complains about (pay attention to failing checks), you've been off by 8k lines. see the job log for the tips how to format
