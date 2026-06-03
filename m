From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openlogi: init at 0.4.1
Date: Wed, 03 Jun 2026 16:41:58 +0000
Message-ID: <527640.rc3350313854@nixpkgs.nixlore.dev>
In-Reply-To: <527640.patch.866ba5293093@nixpkgs.nixlore.dev>
References: <527640@nixpkgs.nixlore.dev> <527640.patch.866ba5293093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527640#discussion_r3350313854
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -2099,6 +2099,12 @@
> [...]
>      name = "Alexis Praga";
>    };
> +  aprilnea = {
> +    email = "dev@aprilnea.me";
> +    github = "AprilNEA";
> +    githubId = 37977109;
> +    name = "AprilNEA";
> +  };

This should be it's own commit: `maintainers: add aprilnea`
