From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tts-mod-vault: init at 1.3.0
Date: Wed, 01 Oct 2025 03:54:38 +0000
Message-ID: <447626.rc2393390952@nixpkgs.nixlore.dev>
In-Reply-To: <447626.patch.184b9e62a97e@nixpkgs.nixlore.dev>
References: <447626@nixpkgs.nixlore.dev> <447626.patch.184b9e62a97e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447626#discussion_r2393390952
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -7851,6 +7851,12 @@
> [...]
>      name = "Daniel Albert";
>    };
> +  esch = {
> +    name = "Austin Eschweiler";
> +    github = "Eschguy";
> +    githubId = 8880292;
> +    email = "austin.eschweiler@gmail.com";
> +  };

maintainer commit must precede the package one -- each commit should not depend on its children
