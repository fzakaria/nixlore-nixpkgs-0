From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nocturne: clean up dependencies for version 1.2.1
Date: Fri, 29 May 2026 20:38:02 +0000
Message-ID: <525632.rc3326802544@nixpkgs.nixlore.dev>
In-Reply-To: <525632.r4392676023@nixpkgs.nixlore.dev>
References: <525632@nixpkgs.nixlore.dev> <525632.r4392676023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525632#discussion_r3326802544
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -20388,6 +20388,12 @@
> [...]
>      githubId = 97425873;
>    };
> +  nyxar77 = {
> +    name = "nyxar77";
> +    github = "nyxar77";
> +    email = "nyxar49@gmail.com";
> +    githubId = 153492661;
> +  };

please split this of to a separate commit titled `maintainers: add nyxar77` preceding the adoption commit
