From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rovium: init at 0.4.0
Date: Sun, 09 Nov 2025 21:00:41 +0000
Message-ID: <459872.rc2508322837@nixpkgs.nixlore.dev>
In-Reply-To: <459872.patch.2f804958b99f@nixpkgs.nixlore.dev>
References: <459872@nixpkgs.nixlore.dev> <459872.patch.2f804958b99f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459872#discussion_r2508322837
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -16394,6 +16394,12 @@
> [...]
>      name = "maxicode";
>    };
> +  maximiliancf = {
> +    email = "maximiliancf.dev@icloud.com";
> +    github = "MaximilianCF";
> +    githubId = 92341177;
> +    name = "Maximilian Canez Fernandes";
> +  };

This should be in a separate commit before everything else, with commit message: `maintainers: add maximiliancf`
