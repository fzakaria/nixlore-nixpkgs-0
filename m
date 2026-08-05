From: "lunagl" <lunagl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] feedo: init at 1.1.31
Date: Wed, 05 Aug 2026 17:47:20 +0000
Message-ID: <498901.rc3722786417@nixpkgs.nixlore.dev>
In-Reply-To: <498901.patch.cf48a0997316@nixpkgs.nixlore.dev>
References: <498901@nixpkgs.nixlore.dev> <498901.patch.cf48a0997316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498901#discussion_r3722786417
X-GitHub-Login: lunagl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -23439,12 +22234,10 @@
> [...]
> -    matrix = "@rachalaraj:matrix.org";
> -    github = "rachalaraj";
> -    githubId = 124191100;
> +  rachitvrma = {
> +    name = "Rachit Kumar Verma";
> +    github = "rachitvrma";
> +    githubId = 155641117;
>    };

this should be a separate commit, see `maintainers/README.md` for details
